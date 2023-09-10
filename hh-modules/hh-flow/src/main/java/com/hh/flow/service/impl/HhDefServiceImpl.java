package com.hh.flow.service.impl;

import com.hh.flow.service.HhDefService;
import com.warm.flow.core.constant.FlowConstant;
import com.warm.flow.core.domain.entity.FlowDefinition;
import com.warm.flow.core.domain.entity.FlowNode;
import com.warm.flow.core.domain.entity.FlowSkip;
import com.warm.flow.core.enums.ApprovalAction;
import com.warm.flow.core.enums.NodeType;
import com.warm.flow.core.service.DefService;
import com.warm.flow.core.service.NodeService;
import com.warm.flow.core.service.SkipService;
import com.warm.flow.core.utils.AssertUtil;
import com.warm.tools.utils.CollUtil;
import com.warm.tools.utils.ObjectUtil;
import com.warm.tools.utils.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import javax.annotation.Resource;
import java.util.*;
import java.util.stream.Collectors;

/**
 * @description:  流程定义serviceImpl
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */
@Service
public class HhDefServiceImpl implements HhDefService {

    @Resource
    private DefService defService;

    @Resource
    private NodeService nodeService;

    @Resource
    private SkipService skipService;

    @Override
    public List<FlowNode> getNodeList(Long definitionId)
    {
        FlowNode flowNode = new FlowNode();
        flowNode.setDefinitionId(definitionId);
        List<FlowNode> flowNodes = nodeService.list(flowNode);
        StringBuffer skipDescribe;
        Map<String, String> nodeMap = flowNodes.stream().collect(Collectors.toMap(FlowNode::getNodeCode, FlowNode::getNodeName));
        for (FlowNode node : flowNodes) {
            skipDescribe = new StringBuffer();
            FlowSkip skip = new FlowSkip();
            skip.setNodeId(node.getId());
            List<FlowSkip> skips = skipService.list(skip);
            for (FlowSkip flowSkip : skips) {
                if(StringUtils.isNotEmpty(ApprovalAction.getValueByKey(flowSkip.getSkipType()))){
                    skipDescribe.append("【").append(ApprovalAction.getValueByKey(flowSkip.getSkipType()))
                            .append("】");
                }
                if(StringUtils.isNotEmpty(flowSkip.getSkipCondition())){
                    skipDescribe.append("满足【").append(flowSkip.getSkipCondition())
                            .append("】条件，");
                }
                skipDescribe.append("流转到").append("【")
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
    public void saveNode(List<FlowNode> flowNodeList, Long definitionId)
    {
        List<Integer> nodeTypes = flowNodeList.stream().map(FlowNode::getNodeType).collect(Collectors.toList());
        AssertUtil.isTrue(nodeTypes.contains(NodeType.START.getKey())
                && nodeTypes.contains(NodeType.END.getKey()), "必须有开始结点和结束结点");

        // 校验每一个流程的开始结点个数
        int startNum = 0;
        for (FlowNode flowNode : flowNodeList) {
            AssertUtil.isTrue(StringUtils.isAllNotEmpty(flowNode.getNodeCode(), flowNode.getNodeName()), "结点编码和结点名称不能为空");
            AssertUtil.isFalse(ObjectUtil.isNull(flowNode.getNodeType()), "结点类型不能为空");
            if (NodeType.START.getKey().equals(flowNode.getNodeType())) {
                startNum++;
                AssertUtil.isFalse(startNum > 1, FlowConstant.MUL_START_NODE);
            }
        }

        FlowNode nodeQuery = new FlowNode();
        nodeQuery.setDefinitionId(definitionId);
        // 获取原始结点
        List<FlowNode> flowNodesOrig = nodeService.list(nodeQuery);

        Set<Long> origNodeIds = flowNodesOrig.stream().map(FlowNode::getId).collect(Collectors.toSet());
        Set<Long> tarNodeIds = flowNodeList.stream().map(FlowNode::getId).collect(Collectors.toSet());

        // 新增结点
        List<FlowNode> nodesAdd = new ArrayList<>();
        // 更新结点
        List<FlowNode> nodesUpdate = new ArrayList<>();
        for (FlowNode flowNode : flowNodeList) {
            if (ObjectUtil.isNull(flowNode.getId())) {
                nodesAdd.add(flowNode);
            } else if (origNodeIds.contains(flowNode.getId())) {
                nodesUpdate.add(flowNode);
            }
        }

        // 删除结点
        List<Long> nodesDelete = new ArrayList<>();
        for (Long origNodeId : origNodeIds) {
            if (!tarNodeIds.contains(origNodeId))
            {
                nodesDelete.add(origNodeId);
            }
        }

        //  执行新增
        FlowDefinition flowDefinition = defService.getById(definitionId);
        for (FlowNode flowNode : nodesAdd) {
            flowNode.setDefinitionId(definitionId);
            flowNode.setVersion(flowDefinition.getVersion());
        }

        if (CollUtil.isNotEmpty(nodesAdd)) {
            nodeService.saveBatch(nodesAdd);
        }

        // 执行更新
        if (CollUtil.isNotEmpty(nodesUpdate)) {
            nodeService.updateBatch(nodesUpdate);
        }

        // 执行删除
        if (CollUtil.isNotEmpty(nodesDelete)) {
            skipService.deleteByNodeIds(nodesDelete);
            nodeService.removeByIds(nodesDelete);
        }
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
        // 校验
        for (FlowSkip flowSkip : skipList) {
            AssertUtil.isTrue(StringUtils.isNotEmpty(flowSkip.getSkipMode()), "跳转方式不能为空");
            AssertUtil.isTrue(StringUtils.isNotEmpty(flowSkip.getSkipType()), "跳转类型不能为空");
            AssertUtil.isTrue(StringUtils.isNotEmpty(flowSkip.getNextNodeCode()), "下一个流程结点编码为空");
        }

        FlowNode node = nodeService.getById(nodeId);
        if (!NodeType.END.getKey().equals(node.getNodeType())) {
            AssertUtil.isFalse(CollectionUtils.isEmpty(skipList), "开始和中间结点必须有跳转规则");
        }
        //跳转条件的集合
        Set<String> conditionSet = new HashSet<>();
        //目标结点的集合 这两个集合都不能重复
        Set<String> targetSet = new HashSet<>();
        //遍历结点下的跳转条件
        for (int i = 0; i < skipList.size(); i++) {
            FlowSkip skip = skipList.get(i);
            //目标结点
            String target = skip.getSkipCondition() + ":" + skip.getNextNodeCode();
            AssertUtil.isBlank(target, FlowConstant.LOST_DEST_NODE);
            AssertUtil.isFalse(targetSet.contains(target), FlowConstant.SAME_DEST_NODE);
            targetSet.add(target);
            String value = skip.getSkipType() + ":" + skip.getSkipCondition();
            AssertUtil.isFalse(conditionSet.contains(value), FlowConstant.SAME_CONDITION_VALUE);
            conditionSet.add(value);

            skip.setNodeId(node.getId());
            skip.setDefinitionId(node.getDefinitionId());
            skip.setNowNodeCode(node.getNodeCode());
        }
        skipService.deleteByNodeId(nodeId);
        skipService.saveBatch(skipList);
    }

}
