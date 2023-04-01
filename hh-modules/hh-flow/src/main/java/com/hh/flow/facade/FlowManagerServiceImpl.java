package com.hh.flow.facade;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.AssertUtil;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.*;
import com.hh.flow.enums.FlowCodeEnum;
import com.hh.flow.enums.NodeTypeEnum;
import com.hh.flow.service.*;
import com.hh.flow.utils.FlowConfigUtil;
import com.hh.flow.vo.FlowCombine;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.InputStream;
import java.util.*;
import java.util.stream.Collectors;

/**
 * @author minliuhua
 * @description: 对外发布工作流的实现类
 * @date: 2023/3/30 15:24
 */
@Service
public class FlowManagerServiceImpl implements FlowManagerService {

    @Resource
    private IFlowInsHisService flowInsHisService;

    @Resource
    private IFlowNodeService nodeService;

    @Resource
    private IFlowSkipService skipService;

    @Resource
    private IFlowInstanceService instanceService;

    @Resource
    private IFlowDefinitionService definitionService;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deployFlow(InputStream is) throws Exception {
        FlowCombine combine = FlowConfigUtil.registerConfig(is);
        // 所有的流程
        List<FlowDefinition> allDefinitions = combine.getAllDefinitions();
        // 所有的流程结点
        List<FlowNode> allNodes = combine.getAllNodes();
        // 所有的流程连线
        List<FlowSkip> allSkips = combine.getAllSkips();
        // 根据不同策略进行新增或者更新
        updateFlow(allDefinitions, allNodes, allSkips);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public FlowInstance startFlow(FlowCodeEnum codeEnum, String businessId
            , FlowUser flowUser) {

        AssertUtil.notNull(codeEnum, FlowConstant.NULL_FLOW_CODE);
        AssertUtil.notBlank(businessId, FlowConstant.NULL_BUSINESS_ID);
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowNode> nodes = nodeService.queryNewVersionFlowPointByFlowCode(codeEnum.getValue());
        // 获取开始结点
        FlowNode startNode = getFirstPoint(nodes);
        return startFlow(startNode, Arrays.asList(businessId), flowUser).get(0);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public List<FlowInstance> startFlow(FlowCodeEnum codeEnum, List<String> businessIds
            , FlowUser flowUser) {
        AssertUtil.notNull(codeEnum, FlowConstant.NULL_FLOW_CODE);
        AssertUtil.isFalse(businessIds == null || businessIds.size() == 0, FlowConstant.NULL_BUSINESS_ID);
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowNode> nodes = nodeService.queryNewVersionFlowPointByFlowCode(codeEnum.getValue());
        // 获取开始结点
        FlowNode startNode = getFirstPoint(nodes);
        return startFlow(startNode, businessIds, flowUser);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public FlowInstance startFlow(FlowCodeEnum codeEnum, String businessId, String version
            , FlowUser flowUser) {
        AssertUtil.notNull(codeEnum, FlowConstant.NULL_FLOW_CODE);
        AssertUtil.notBlank(businessId, FlowConstant.NULL_BUSINESS_ID);
        AssertUtil.notBlank(version, FlowConstant.NULL_FLOW_VERSION);
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowNode> nodes = nodeService.queryFlowPointByFlowCodeAndVersion(codeEnum.getValue(), version);
        // 获取开始结点
        FlowNode startNode = getFirstPoint(nodes);
        return startFlow(startNode, Arrays.asList(businessId), flowUser).get(0);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public List<FlowInstance> startFlow(FlowCodeEnum codeEnum, List<String> businessIds, String version
            , FlowUser flowUser) {
        AssertUtil.notNull(codeEnum, FlowConstant.NULL_FLOW_CODE);
        AssertUtil.isFalse(businessIds == null || businessIds.size() == 0, FlowConstant.NULL_BUSINESS_ID);
        AssertUtil.notBlank(version, FlowConstant.NULL_FLOW_VERSION);
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowNode> nodes = nodeService.queryFlowPointByFlowCodeAndVersion(codeEnum.getValue(), version);
        // 获取开始结点
        FlowNode startNode = getFirstPoint(nodes);
        return startFlow(startNode, businessIds, flowUser);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public FlowInstance skipFlow(Long definitionId, String conditionValue, FlowUser flowUser) throws Exception {
        return skipFlow(Arrays.asList(definitionId), conditionValue, null, flowUser).get(0);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public List<FlowInstance> skipFlow(List<Long> definitionIds, String conditionValue, FlowUser flowUser) throws Exception {
        return skipFlow(definitionIds, conditionValue, null, flowUser);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public FlowInstance skipFlow(Long definitionId, String conditionValue, String message, FlowUser flowUser) throws Exception {
        return skipFlow(Arrays.asList(definitionId), conditionValue, message, flowUser).get(0);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public List<FlowInstance> skipFlow(List<Long> definitionIds, String conditionValue, String message
            , FlowUser flowUser) {
        AssertUtil.isFalse(message != null && message.length() > 500, FlowConstant.MSG_OVER_LENGTH);
        // 获取当前流程
        List<FlowInstance> instances = instanceService.queryByidWithUpdateLock(definitionIds);
        AssertUtil.isFalse(instances == null || instances.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        AssertUtil.isFalse(instances.size() < definitionIds.size(), FlowConstant.NOT_FOUNT_FLOW);
        // 校验这些流程的流程状态是否相同，只有相同的情况下，下面才好做统一处理
        checkSameStatus(instances);
        List<FlowInsHis> insHisList = new ArrayList<>();
        // 获取去关联的结点
        FlowNode nextNode = getNextPoint(instances.get(0).getDefinitionId(), instances.get(0).getNodeCode()
                , conditionValue, flowUser);
        for (int i = 0; i < instances.size(); i++) {
            FlowInstance instance = instances.get(i);
            // 设置流程实例历史信息
            FlowInsHis insHis = setSkipInsHis(conditionValue, message, instance, nextNode, flowUser);
            insHisList.add(insHis);

            // 设置流程实例信息
            setSkipInstance(nextNode, instance);
        }

        flowInsHisService.batchInsert(insHisList);
        instanceService.batchUpdate(instances);
        return instances;
    }

    /**
     * 每次只做新增操作,保证新增的flowCode+version是唯一的
     *
     * @param allDefinitions
     * @param allNodes
     * @param allSkips
     */
    private void updateFlow(List<FlowDefinition> allDefinitions, List<FlowNode> allNodes, List<FlowSkip> allSkips) {
        List<String> flowCodeList = allDefinitions.stream().map(t -> t.getFlowCode()).collect(Collectors.toList());
        List<FlowDefinition> flowDefinitions = definitionService.queryByCodeList(flowCodeList);
        for (int i = 0; i < allDefinitions.size(); i++) {
            FlowDefinition newDefinition = allDefinitions.get(i);
            for (int j = 0; j < flowDefinitions.size(); j++) {
                FlowDefinition beforeDefinition = flowDefinitions.get(j);
                if (newDefinition.getFlowCode().equals(beforeDefinition.getFlowCode()) && newDefinition.getVersion().equals(beforeDefinition.getVersion())) {
                    throw new ServiceException(newDefinition.getFlowCode() + "(" + newDefinition.getVersion() + ")" + FlowConstant.ALREADY_EXIST);
                }
            }
        }
        if (flowCodeList.size() > 0) {
            // 把之前的流程全部关闭,为开启新的流程做准备
            definitionService.closeFlowByCodeList(flowCodeList);
            definitionService.batchInsert(allDefinitions);
            nodeService.batchInsert(allNodes);
            skipService.batchInsert(allSkips);
        }
    }

    /**
     * 根据开始的结点,业务id集合开启流程
     *
     * @param startNode
     * @param ids
     * @return
     */
    private List<FlowInstance> startFlow(FlowNode startNode, List<String> ids , FlowUser flowUser) {
        List<FlowInstance> instances = new ArrayList<>();
        List<FlowInsHis> insHisList = new ArrayList<>();
        // 查询下一个流程的集合
        FlowNode firstTrueNode = getNextPoint(startNode.getDefinitionId(), NodeTypeEnum.start.getValue()
                , null, flowUser);
        for (int i = 0; i < ids.size(); i++) {
            String businessId = ids.get(i);
            AssertUtil.notBlank(businessId, FlowConstant.NULL_BUSINESS_ID);
            // 设置流程实例对象
            FlowInstance instance = setStartInstance(startNode, firstTrueNode, businessId, flowUser);
            // 设置流程实例历史记录对象
            FlowInsHis insHis = setStartInsHis(startNode, firstTrueNode, instance, flowUser);
            instances.add(instance);
            insHisList.add(insHis);
        }
        instanceService.batchInsert(instances);
        flowInsHisService.batchInsert(insHisList);
        return instances;
    }

    /**
     * 设置流程实例信息
     * @param nextNode
     * @param instance
     */
    private void setSkipInstance(FlowNode nextNode, FlowInstance instance) {
        instance.setUpdateTime(new Date());
        instance.setNodeCode(nextNode.getNodeCode());
        instance.setNodeName(nextNode.getNodeName());
        instance.setFlowStatus(nextNode.getNodeType());
    }

    /**
     * 设置流程实例历史信息
     * @param conditionValue
     * @param message
     * @param instance
     * @param nextNode
     * @return
     */
    private FlowInsHis setSkipInsHis(String conditionValue, String message, FlowInstance instance
            , FlowNode nextNode, FlowUser flowUser) {
        // TODO min 后续抽取用户角色
        FlowInsHis insHis = new FlowInsHis();
        insHis.setId(IdUtils.snowflakeId());
        insHis.setInstanceId(instance.getId());
        insHis.setNodeFrom(instance.getNodeCode());
        insHis.setNodeFromName(instance.getNodeName());
        insHis.setNodeTo(nextNode.getNodeCode());
        insHis.setNodeToName(nextNode.getNodeName());
        insHis.setConditionValue(conditionValue);
        insHis.setMessage(message);
        insHis.setCreateTime(new Date());
        insHis.setUserCode(flowUser.getUserName());
        insHis.setUserName(flowUser.getNickName());
        return insHis;
    }

    /**
     * 设置流程实例对象
     * @param startNode
     * @param firstTrueNode
     * @param businessId
     * @return
     */
    private FlowInstance setStartInstance(FlowNode startNode, FlowNode firstTrueNode, String businessId
            , FlowUser flowUser) {
        // TODO min 后续抽取用户角色
        FlowInstance instance = new FlowInstance();
        Date now = new Date();
        Long id = IdUtils.snowflakeId();
        instance.setId(id);
        instance.setDefinitionId(firstTrueNode.getDefinitionId());
        instance.setBusinessId(businessId);
        // 关联业务id,起始后面可以不用到业务id,传业务id目前来看只是为了批量创建流程的时候能创建出有区别化的流程,也是为了后期需要用到businessId。
        instance.setNodeCode(firstTrueNode.getNodeCode());
        instance.setNodeName(firstTrueNode.getNodeName());
        instance.setFlowStatus(firstTrueNode.getNodeType());
        instance.setFlowVersion(startNode.getVersion());
        instance.setCreateTime(now);
        instance.setUpdateTime(now);
        instance.setUserCode(flowUser.getUserName());
        instance.setUserName(flowUser.getNickName());
        return instance;
    }

    /**
     * 设置流程实例历史记录对象
     * @param startNode
     * @param firstTrueNode
     * @param instance
     * @return
     */
    private FlowInsHis setStartInsHis(FlowNode startNode, FlowNode firstTrueNode, FlowInstance instance
            , FlowUser flowUser) {
        // TODO min 后续抽取用户角色
        FlowInsHis insHis = new FlowInsHis();
        insHis.setId(IdUtils.snowflakeId());
        insHis.setInstanceId(instance.getId());
        insHis.setNodeFrom(startNode.getNodeCode());
        insHis.setNodeFromName(startNode.getNodeName());
        insHis.setNodeTo(firstTrueNode.getNodeCode());
        insHis.setNodeToName(firstTrueNode.getNodeName());
        insHis.setCreateTime(new Date());
        insHis.setUserCode(flowUser.getUserName());
        insHis.setUserName(flowUser.getNickName());
        return insHis;
    }

    /**
     * 批量流程校验,如批量处理一批流程,其中有些流程在a状态，有些在b状态，这样就会抛MUL_FROM_STATUS异常。
     * 这种情况调整为根据流程状态进行分批批量跳转就可以了
     *
     * @param instances
     */
    private void checkSameStatus(List<FlowInstance> instances) {
        Map<String, List<FlowInstance>> groupMap = instances.stream().collect(Collectors.groupingBy(t -> t.getDefinitionId() + "_" + t.getNodeCode()));
        if (groupMap.size() > 1) {
            throw new ServiceException(FlowConstant.MUL_FROM_STATUS);
        }
    }

    /**
     * 权限和条件校验
     *
     * @param skips
     * @param conditionValue
     * @return
     */
    private FlowSkip checkAuthAndCondition(List<FlowSkip> skips, String conditionValue, FlowUser flowUser) {
        if (skips == null || skips.size() == 0) {
            return null;
        }
        if (conditionValue == null) {
            skips = skips.stream().filter(t -> StringUtils.isBlank(t.getConditionValue())).collect(Collectors.toList());
        } else {
            skips = skips.stream().filter(t -> conditionValue.equals(t.getConditionValue())).collect(Collectors.toList());
        }

        // TODO min 后续抽取用户角色
        List<FlowRole> roleList = flowUser.getRoles();
        AssertUtil.isFalse(roleList == null || roleList.size() == 0, FlowConstant.NOT_ROLE_PERMISSIONS);
        for (int i = skips.size() - 1; i >= 0; i--)
        {
        	int j = 0;
        	for (; j < roleList.size(); j++)
        	{
        		if (StringUtils.isBlank(skips.get(i).getRoleCode()))
        		{
        			break;// 无需做角色过滤
        		}
        		else if (skips.get(i).getRoleCode().equals(roleList.get(j).getRoleKey()))
        		{
        			break;
        		}
        	}
        	if (j == roleList.size())
        	{// 未匹配到角色
        		skips.remove(i);
        	}
        }
        AssertUtil.isFalse(skips.size() > 1, FlowConstant.MUL_DEST_NODE);
        AssertUtil.isFalse(skips.size() == 0, FlowConstant.NULL_DEST_NODE);
        if (skips.size() == 0) {
            return null;
        } else {
            // 第一个结点
            return skips.get(0);
        }
    }

    /**
     * 根据流程id+当前流程结点编码获取与之直接关联(其为源结点)的结点。 definitionId:流程id nodeCode:当前流程状态
     * conditionValue:跳转条件,没有填写的话不做校验
     *
     * @param definitionId
     * @param nodeCode
     * @param conditionValue
     * @return
     */
    private FlowNode getNextPoint(Long definitionId, String nodeCode, String conditionValue
            , FlowUser flowUser) {
        AssertUtil.notNull(definitionId, FlowConstant.NOT_DEFINITION_ID);
        AssertUtil.notBlank(nodeCode, FlowConstant.LOST_NODE_CODE);
        FlowSkip skipCondition = new FlowSkip();
        skipCondition.setDefinitionId(definitionId);
        List<FlowSkip> skips = skipService.selectList(skipCondition);
        // key是当前结点编码,value是其关联的线
        Map<String, ArrayList<FlowSkip>> skipMap = new HashMap<>();
        for (int i = 0; i < skips.size(); i++) {
            FlowSkip skip = skips.get(i);
            String nowNodeCode = skip.getNowNodeCode();
            ArrayList<FlowSkip> relaList = skipMap.get(nowNodeCode);
            if (relaList == null) {
                relaList = new ArrayList<>();
                relaList.add(skip);
                skipMap.put(nowNodeCode, relaList);
            } else {
                relaList.add(skip);
            }
        }
        List<FlowSkip> flowSkips = skipMap.get(nodeCode);
        FlowSkip nextSkip = checkAuthAndCondition(flowSkips, conditionValue, flowUser);
        AssertUtil.isFalse(nextSkip == null, FlowConstant.NULL_DEST_NODE);
        FlowNode query = new FlowNode();
        query.setDefinitionId(definitionId);
        query.setNodeCode(nextSkip.getNextNodeCode());
        List<FlowNode> nodes = nodeService.selectList(query);
        AssertUtil.isFalse(nodes.size() == 0, FlowConstant.NOT_NODE_DATA);
        AssertUtil.isFalse(nodes.size() > 1, "[" + nextSkip.getNextNodeCode() + "]" + FlowConstant.SAME_NODE_CODE);
        return nodes.get(0);

    }

    /**
     * 有且只能有一个开始结点
     *
     * @param nodes
     * @return
     */
    private FlowNode getFirstPoint(List<FlowNode> nodes) {
        for (int i = 0; i < nodes.size(); i++) {
            if (NodeTypeEnum.start.getKey().equals(nodes.get(i).getNodeType())) {
                return nodes.get(i);
            }
        }
        throw new ServiceException(FlowConstant.LOST_START_NODE);
    }
}
