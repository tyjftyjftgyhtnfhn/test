package com.hh.flow.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.domain.FlowNode;
import com.hh.flow.mapper.FlowNodeMapper;
import com.hh.flow.service.IFlowNodeService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import javax.validation.constraints.NotBlank;
import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * 流程结点Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowNodeServiceImpl extends BaseServiceImpl<FlowNode, Long> implements IFlowNodeService {
    @Resource
    private FlowNodeMapper nodeMapper;

    @Override
    public FlowNodeMapper getBaseMapper() {
        return nodeMapper;
    }

    @Override
    public List<FlowNode> queryNewVersionFlowNodeByFlowCode(@NotBlank String flowCode) {
        return nodeMapper.queryNewVersionFlowNodeByFlowCode(flowCode);
    }

    @Override
    public List<FlowNode> queryFlowNodeByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version) {
        return nodeMapper.queryFlowNodeByFlowCodeAndVersion(flowCode, version);
    }

    @Override
    public int deleteByDefinitionId(Long definitionId){
        return nodeMapper.deleteByDefinitionId(definitionId);
    }

    @Override
    public ExampleWrapper<FlowNode, Long> buildExample(FlowNode flowNode) {
        ExampleWrapper<FlowNode, Long> wrapper = nodeMapper.wrapper();
        wrapper.eq(ObjectUtil.isNotNull(flowNode.getNodeType()), FlowNode::getNodeType, flowNode.getNodeType());
        wrapper.eq(ObjectUtil.isNotNull(flowNode.getDefinitionId()), FlowNode::getDefinitionId, flowNode.getDefinitionId());
        wrapper.contains(StringUtils.isNotBlank(flowNode.getNodeName()), FlowNode::getNodeName, flowNode.getNodeName());
        wrapper.eq(StringUtils.isNotBlank(flowNode.getNodeCode()), FlowNode::getNodeCode, flowNode.getNodeCode());
        wrapper.eq(StringUtils.isNotBlank(flowNode.getRoleCode()), FlowNode::getRoleCode, flowNode.getRoleCode());
        wrapper.contains(StringUtils.isNotBlank(flowNode.getRoleName()), FlowNode::getRoleName, flowNode.getRoleName());
        wrapper.eq(StringUtils.isNotBlank(flowNode.getVersion()), FlowNode::getVersion, flowNode.getVersion());
        return wrapper;
    }
}
