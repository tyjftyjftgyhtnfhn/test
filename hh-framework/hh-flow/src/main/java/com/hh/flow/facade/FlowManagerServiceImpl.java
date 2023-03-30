package com.hh.flow.facade;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.CommonAssert;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.*;
import com.hh.flow.enums.FlowCodeEnum;
import com.hh.flow.service.*;
import com.hh.flow.utils.FlowConfigUtil;
import com.hh.flow.vo.FlowCombine;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.domain.SysRole;
import com.hh.system.api.domain.SysUser;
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
    private IFlowInstanceHisService instanceHisService;

    @Resource
    private IFlowNodeService nodeService;

    @Resource
    private IFlowSkipService skipService;

    @Resource
    private IFlowInstanceService instanceService;

    @Resource
    private IFlowDefinitionService definitionService;

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public void registerFlowConfig(InputStream is) throws Exception {
        FlowCombine combine = FlowConfigUtil.registerConfig(is);
        // 所有的流程
        List<FlowDefinition> allDefinitions = combine.getAllDefinitions();
        // 所有的流程结点
        List<FlowNode> allNodes = combine.getAllNodes();
        // 所有的流程连线
        List<FlowSkip> allSkips = combine.getAllSkips();
        // 根据不同策略进行新增或者更新
        updateFlowstrategy(allDefinitions, allNodes, allSkips);
    }

    /**
     * 每次只做新增操作,保证新增的flowCode+version是唯一的
     *
     * @param allDefinitions
     * @param allNodes
     * @param allSkips
     */
    private void updateFlowstrategy(List<FlowDefinition> allDefinitions, List<FlowNode> allNodes, List<FlowSkip> allSkips) {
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

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowInstance startNewWorkflow(FlowCodeEnum codeEnum, String businessId) {

        CommonAssert.notNull(codeEnum, "流程不能为空!");
        CommonAssert.notBlank(businessId, "业务id不能为空!");
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowNode> nodes = nodeService.queryNewVersionFlowPointByFlowCode(codeEnum.getValue());
        FlowNode startNode = getFirstPoint(nodes);// 获取开始结点
        return startAWorkFlow(startNode, Arrays.asList(businessId)).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowInstance> startNewWorkflow(FlowCodeEnum codeEnum, List<String> businessIds) {
        CommonAssert.notNull(codeEnum, "流程不能为空!");
        CommonAssert.isFalse(businessIds == null || businessIds.size() == 0, "业务id不能为空!");
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowNode> nodes = nodeService.queryNewVersionFlowPointByFlowCode(codeEnum.getValue());
        FlowNode startNode = getFirstPoint(nodes);// 获取开始结点
        return startAWorkFlow(startNode, businessIds);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowInstance startNewWorkflow(FlowCodeEnum codeEnum, String businessId, String version) {
        CommonAssert.notNull(codeEnum, "流程不能为空!");
        CommonAssert.notBlank(businessId, "业务id不能为空!");
        CommonAssert.notBlank(version, "流程版本不能为空!");// 既然调了该方法，我们就认定你是需要传版本号的，所以不能为空
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowNode> nodes = nodeService.queryFlowPointByFlowCodeAndVersion(codeEnum.getValue(), version);
        FlowNode startNode = getFirstPoint(nodes);// 获取开始结点
        return startAWorkFlow(startNode, Arrays.asList(businessId)).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowInstance> startNewWorkflow(FlowCodeEnum codeEnum, List<String> businessIds, String version) {
        CommonAssert.notNull(codeEnum, "流程不能为空!");
        CommonAssert.isFalse(businessIds == null || businessIds.size() == 0, "业务id不能为空!");
        CommonAssert.notBlank(version, "流程版本不能为空!");// 既然调了该方法，我们就认定你是需要传版本号的，所以不能为空
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowNode> nodes = nodeService.queryFlowPointByFlowCodeAndVersion(codeEnum.getValue(), version);
        FlowNode startNode = getFirstPoint(nodes);// 获取开始结点
        return startAWorkFlow(startNode, businessIds);
    }

    /**
     * 根据开始的结点,业务id集合开启流程
     *
     * @param startNode
     * @param ids
     * @return
     */
    private List<FlowInstance> startAWorkFlow(FlowNode startNode, List<String> ids) {
        List<FlowInstance> instances = new ArrayList<FlowInstance>();
        List<FlowInstanceHis> instanceHisList = new ArrayList<FlowInstanceHis>();
        // 查询下一个流程的集合
        FlowNode firstTrueNode = getNextPoint(startNode.getDefinitionId(), "start" , null);
        for (int i = 0; i < ids.size(); i++) {
            String businessId = ids.get(i);
            CommonAssert.notBlank(businessId, FlowConstant.NULL_BUSINESS_ID);
            // TODO min 后面关联用户
            SysUser user = SecurityUtils.getLoginUser().getUser();
            FlowInstance instance = new FlowInstance();
            Date now = new Date();
            Long id = IdUtils.snowflakeId();
            instance.setId(id);
            instance.setDefinitionId(firstTrueNode.getDefinitionId());// 记录流程id
            instance.setBusinessId(businessId);
            // 关联业务id,起始后面可以不用到业务id,传业务id目前来看只是为了批量创建流程的时候能创建出有区别化的流程,也是为了后期需要用到businessId。
            instance.setFlowCode(firstTrueNode.getNodeCode());
            instance.setFlowName(firstTrueNode.getNodeName());
            instance.setFlowVersion(startNode.getVersion());
            instance.setCreateTime(now);
            instance.setUpdateTime(now);
            instance.setUserCode(user.getUserName());
            instance.setUserName(user.getNickName());

            FlowInstanceHis instanceHis = new FlowInstanceHis();
            instanceHis.setId(IdUtils.snowflakeId());
            instanceHis.setFlowFrom(startNode.getNodeCode());
            instanceHis.setFlowFromName(startNode.getNodeName());
            instanceHis.setFlowTo(firstTrueNode.getNodeCode());
            instanceHis.setFlowToName(firstTrueNode.getNodeName());
            instanceHis.setConditionValue("开启流程");
            instanceHis.setCreateTime(new Date());
            // TODO min 后面关联用户
            instanceHis.setUserCode(user.getUserName());
            instanceHis.setUserName(user.getNickName());// 谁开启的流程
            instanceHis.setInstanceId(id);// 关联流程
            instances.add(instance);
            instanceHisList.add(instanceHis);
        }
        instanceService.batchInsert(instances);
        instanceHisService.batchInsert(instanceHisList);
        return instances;
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowInstance jumpFlow(Long definitionId, String conditionValue) throws Exception {
        return jumpFlow(Arrays.asList(definitionId), conditionValue, null).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowInstance> jumpFlow(List<Long> definitionIds, String conditionValue) throws Exception {
        return jumpFlow(definitionIds, conditionValue, null);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowInstance jumpFlow(Long definitionId, String conditionValue, String message) throws Exception {
        return jumpFlow(Arrays.asList(definitionId), conditionValue, message).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowInstance> jumpFlow(List<Long> definitionIds, String conditionValue, String message) throws Exception {
        CommonAssert.isFalse(message != null && message.length() > 500, "意见长度过长!");
        List<FlowInstance> instances = instanceService.queryByidWithUpdateLock(definitionIds);// 获取当前流程
        CommonAssert.isFalse(instances == null || instances.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        CommonAssert.isFalse(instances.size() < definitionIds.size(), FlowConstant.NOT_FOUNT_FLOW);
        valiSameFromStatu(instances);// 校验这些流程的流程状态是否相同，只有相同的情况下，下面才好做统一处理
        FlowNode nextNode = getNextPoint(instances.get(0).getDefinitionId(), instances.get(0).getFlowCode(), conditionValue);// 获取去关联的结点
        List<FlowInstanceHis> instanceHisList = new ArrayList<FlowInstanceHis>();

        for (int i = 0; i < instances.size(); i++) {
            FlowInstance instance = instances.get(i);
            FlowInstanceHis instanceHis = new FlowInstanceHis();
            instanceHis.setId(IdUtils.snowflakeId());
            instanceHis.setCreateTime(new Date());
            instanceHis.setInstanceId(instance.getId());
            instanceHis.setFlowFrom(instance.getFlowCode());
            instanceHis.setFlowFromName(instance.getFlowName());
            instanceHis.setFlowTo(nextNode.getNodeCode());
            instanceHis.setFlowToName(nextNode.getNodeName());
            instanceHis.setConditionValue(conditionValue);
            instanceHis.setMessage(message);
            instanceHisList.add(instanceHis);
            // TODO min 后面关联用户
            SysUser user = SecurityUtils.getLoginUser().getUser();
            instanceHis.setUserCode(user.getUserName());
            instanceHis.setUserName(user.getNickName());
            instance.setUpdateTime(new Date());
            instance.setFlowCode(nextNode.getNodeCode());// 记录新的流程状态编码
            instance.setFlowName(nextNode.getNodeName());// 记录新的流程状态名称

        }

        instanceHisService.batchInsert(instanceHisList);
        instanceService.batchUpdate(instances);
        return instances;
    }

    /**
     * 批量流程校验,如批量处理一批流程,其中有些流程在a状态，有些在b状态，这样就会抛MUL_FROM_STATUS异常。
     * 这种情况调整为根据流程状态进行分批批量跳转就可以了
     *
     * @param instances
     */
    private void valiSameFromStatu(List<FlowInstance> instances) {
        Map<String, List<FlowInstance>> groupMap = instances.stream().collect(Collectors.groupingBy(t -> t.getDefinitionId() + "_" + t.getFlowCode()));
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
    private FlowSkip valiAuthAndCondition(List<FlowSkip> skips, String conditionValue) {
        if (skips == null || skips.size() == 0) {
            return null;
        }
        if (conditionValue == null) {
            skips = skips.stream().filter(t -> StringUtils.isBlank(t.getConditionValue())).collect(Collectors.toList());
        } else {
            skips = skips.stream().filter(t -> conditionValue.equals(t.getConditionValue())).collect(Collectors.toList());
        }

        // TODO min 后面关联用户
        List<SysRole> roleList = SecurityUtils.getLoginUser().getUser().getRoles();
        CommonAssert.isFalse(roleList == null || roleList.size() == 0, "当前账号无角色权限!");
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
        CommonAssert.isFalse(skips.size() > 1, FlowConstant.MUL_DEST_NODE);
        CommonAssert.isFalse(skips.size() == 0, FlowConstant.NULL_DEST_NODE);
        if (skips.size() == 0) {
            return null;
        } else {
            return skips.get(0);// 第一个结点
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
    private FlowNode getNextPoint(Long definitionId, String nodeCode, String conditionValue) {
        CommonAssert.notNull(definitionId, "流程定义id不能为空!");
        CommonAssert.notBlank(nodeCode, "当前结点编码不能为空!");
        FlowSkip skipCondition = new FlowSkip();
        skipCondition.setDefinitionId(definitionId);
        List<FlowSkip> skips = skipService.selectList(skipCondition);
        Map<String, ArrayList<FlowSkip>> skipMap = new HashMap<>();// key是当前结点编码,value是其关联的线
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
        FlowSkip nextSkip = valiAuthAndCondition(flowSkips, conditionValue);
        CommonAssert.isFalse(nextSkip == null, FlowConstant.NULL_DEST_NODE);
        FlowNode query = new FlowNode();
        query.setDefinitionId(definitionId);
        query.setNodeCode(nextSkip.getNextNodeCode());
        List<FlowNode> nodes = nodeService.selectList(query);
        CommonAssert.isFalse(nodes.size() == 0, "流程结点数据缺失!");
        CommonAssert.isFalse(nodes.size() > 1, "[" + nextSkip.getNextNodeCode() + "]存在同名结点!");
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
            if (0 == nodes.get(i).getNodeType()) {
                return nodes.get(i);
            }
        }
        throw new ServiceException("该流程没有开始结点,请检查该流程的结构!");
    }
}
