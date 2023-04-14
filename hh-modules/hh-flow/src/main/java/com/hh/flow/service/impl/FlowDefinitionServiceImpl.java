package com.hh.flow.service.impl;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.AssertUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.domain.FlowNode;
import com.hh.flow.domain.FlowSkip;
import com.hh.flow.enums.NodeType;
import com.hh.flow.enums.PublishStatus;
import com.hh.flow.mapper.FlowDefinitionMapper;
import com.hh.flow.service.IFlowDefinitionService;
import com.hh.flow.service.IFlowNodeService;
import com.hh.flow.service.IFlowSkipService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.RequestBody;

import javax.annotation.Resource;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 流程定义Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowDefinitionServiceImpl extends BaseServiceImpl<FlowDefinition> implements IFlowDefinitionService {
    @Resource
    private FlowDefinitionMapper definitionMapper;

    @Resource
    private IFlowNodeService nodeService;

    @Resource
    private IFlowSkipService skipService;

    @Override
    public FlowDefinitionMapper getBaseMapper() {
        return definitionMapper;
    }

    @Override
    public List<FlowDefinition> queryByCodeList(List<String> flowCodeList) {
        return definitionMapper.queryByCodeList(flowCodeList);
    }

    @Override
    public void closeFlowByCodeList(List<String> flowCodeList) {
        definitionMapper.closeFlowByCodeList(flowCodeList);
    }

    @Override
    public List<FlowNode> getNodeList(Long definitionId)
    {
        FlowNode flowNode = new FlowNode();
        flowNode.setDefinitionId(definitionId);
        List<FlowNode> flowNodes = nodeService.selectList(flowNode);
        StringBuffer skipDescribe;
        Map<String, String> nodeMap = flowNodes.stream().collect(Collectors.toMap(FlowNode::getNodeCode, FlowNode::getNodeName));
        for (FlowNode node : flowNodes) {
            skipDescribe = new StringBuffer();
            FlowSkip skip = new FlowSkip();
            skip.setNodeId(node.getId());
            List<FlowSkip> skips = skipService.selectList(skip);
            for (FlowSkip flowSkip : skips) {
                skipDescribe.append("【").append(flowSkip.getConditionValue()).append("】").append("后跳转到").append("【")
                        .append(nodeMap.get(flowSkip.getNextNodeCode())).append("】;  ");
            }
            if (StringUtils.isEmpty(skipDescribe.toString())) {
                node.setSkipDescribe("无");
            } else {
                node.setSkipDescribe(skipDescribe.toString());
            }
        }

        return flowNodes;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void saveNode(@RequestBody List<FlowNode> flowNodeList, Long definitionId)
    {
        // TODO min 需要关联skip，最好区间删除、新增、更新类型
        List<Integer> nodeTypes = flowNodeList.stream().map(FlowNode::getNodeType).collect(Collectors.toList());
        AssertUtil.isFalse(nodeTypes.contains(NodeType.start.getKey())
                && nodeTypes.contains(NodeType.end.getKey()), "必须有开始结点和结束结点");
        FlowDefinition flowDefinition = selectById(definitionId);
        nodeService.deleteByDefinitionId(definitionId);
        for (FlowNode flowNode : flowNodeList) {
            flowNode.setDefinitionId(definitionId);
            flowNode.setVersion(flowDefinition.getVersion());
        }
        nodeService.batchInsert(flowNodeList);
    }

    /**
     * 保存流程跳转
     * @param skipList
     * @param nodeId
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void saveSkip(List<FlowSkip> skipList, Long nodeId)
    {
        FlowNode node = nodeService.selectById(nodeId);
        //跳转条件的集合
        Set<String> conditionSet = new HashSet<>();
        //目标结点的集合 这两个集合都不能重复
        Set<String> targetSet = new HashSet<>();
        //遍历结点下的跳转条件
        for (int i = 0; i < skipList.size(); i++) {
            FlowSkip skip = skipList.get(i);
            //目标结点
            String target = skip.getNextNodeCode();
            AssertUtil.isBlank(target, FlowConstant.LOST_DEST_NODE);
            AssertUtil.isTrue(targetSet.contains(target), FlowConstant.SAME_DEST_NODE);
            targetSet.add(target);
            String value = skip.getConditionValue();
            AssertUtil.isTrue(conditionSet.contains(value), FlowConstant.SAME_CONDITION_VALUE);
            conditionSet.add(value);

            skip.setNodeId(node.getId());
            skip.setDefinitionId(node.getDefinitionId());
            skip.setNowNodeCode(node.getNodeCode());
        }
        skipService.deleteByNodeId(nodeId);
        skipService.batchInsert(skipList);
    }


    /**
     * 删除流程定义
     * @param ids
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public int remove(List<Long> ids)
    {
        definitionMapper.deleteFlowNodeByDefinitionIds(ids);
        definitionMapper.deleteFlowSkipByDefinitionIds(ids);
        return deleteByIds(ids);
    }

    @Override
    public int publish(Long id)
    {
        FlowDefinition definition = selectById(id);
        List<String> flowCodeList = Arrays.asList(definition.getFlowCode());
        List<FlowDefinition> flowDefinitions = queryByCodeList(flowCodeList);
        for (FlowDefinition beforeDefinition : flowDefinitions) {
            if (definition.getFlowCode().equals(beforeDefinition.getFlowCode()) && definition.getVersion().equals(beforeDefinition.getVersion())) {
                throw new ServiceException(definition.getFlowCode() + "(" + definition.getVersion() + ")" + FlowConstant.ALREADY_EXIST);
            }
        }
        // 把之前的流程定义改为已失效
        closeFlowByCodeList(flowCodeList);

        FlowDefinition flowDefinition = new FlowDefinition();
        flowDefinition.setId(id);
        flowDefinition.setIsPublish(PublishStatus.PUBLISHED.getKey());
        return update(flowDefinition);
    }
}
