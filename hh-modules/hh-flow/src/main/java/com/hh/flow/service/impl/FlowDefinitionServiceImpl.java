package com.hh.flow.service.impl;

import com.hh.common.utils.AssertUtil;
import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.domain.FlowNode;
import com.hh.flow.enums.NodeTypeEnum;
import com.hh.flow.mapper.FlowDefinitionMapper;
import com.hh.flow.service.IFlowDefinitionService;
import com.hh.flow.service.IFlowNodeService;
import com.hh.mybatis.domain.R;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.RequestBody;

import javax.annotation.Resource;
import java.util.List;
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
    @Transactional(rollbackFor = Exception.class)
    public void saveNode(@RequestBody List<FlowNode> flowNodeList, Long definitionId)
    {
        List<Integer> nodeTypes = flowNodeList.stream().map(FlowNode::getNodeType).collect(Collectors.toList());
        AssertUtil.isTrue(nodeTypes.contains(NodeTypeEnum.start.getKey())
                && nodeTypes.contains(NodeTypeEnum.end.getKey()), "必须有开始结点和结束结点");
        FlowDefinition flowDefinition = selectById(definitionId);
        nodeService.deleteByDefinitionId(definitionId);
        for (FlowNode flowNode : flowNodeList) {
            flowNode.setDefinitionId(definitionId);
            flowNode.setVersion(flowDefinition.getVersion());
        }
        nodeService.batchInsert(flowNodeList);
    }
}
