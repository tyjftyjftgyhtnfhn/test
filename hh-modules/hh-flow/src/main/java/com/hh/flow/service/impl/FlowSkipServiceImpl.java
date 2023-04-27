package com.hh.flow.service.impl;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.ObjectUtil;
import com.hh.common.exception.ServiceException;
import com.hh.common.utils.AssertUtil;
import com.hh.common.utils.StringUtils;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowNode;
import com.hh.flow.domain.FlowSkip;
import com.hh.flow.mapper.FlowSkipMapper;
import com.hh.flow.service.IFlowNodeService;
import com.hh.flow.service.IFlowSkipService;
import com.hh.mybatis.domain.R;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.RequestBody;

import javax.annotation.Resource;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * 结点跳转关联Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowSkipServiceImpl extends BaseServiceImpl<FlowSkip, Long> implements IFlowSkipService {
    @Resource
    private FlowSkipMapper flowSkipMapper;

    @Override
    public FlowSkipMapper getBaseMapper() {
        return flowSkipMapper;
    }

    @Override
    public int deleteByNodeId(Long nodeId) {
        return flowSkipMapper.deleteByNodeId(nodeId);
    }

    /**
     * 根据nodeIds删除
     *
     * @param nodeIds 需要删除的nodeIds
     * @return 结果
     */
    @Override
    public int deleteByNodeIds(List<Long> nodeIds)
    {
        return flowSkipMapper.deleteByNodeIds(nodeIds);
    }

    @Override
    public ExampleWrapper<FlowSkip, Long> buildExample(FlowSkip flowSkip) {
        ExampleWrapper<FlowSkip, Long> wrapper = flowSkipMapper.wrapper();
        wrapper.eq(ObjectUtil.isNotNull(flowSkip.getDefinitionId()), FlowSkip::getDefinitionId, flowSkip.getDefinitionId());
        wrapper.eq(ObjectUtil.isNotNull(flowSkip.getNodeId()), FlowSkip::getNodeId, flowSkip.getNodeId());
        wrapper.eq(StringUtils.isNotBlank(flowSkip.getNowNodeCode()), FlowSkip::getNowNodeCode, flowSkip.getNowNodeCode());
        wrapper.eq(StringUtils.isNotBlank(flowSkip.getNextNodeCode()), FlowSkip::getNextNodeCode, flowSkip.getNextNodeCode());
        wrapper.eq(StringUtils.isNotBlank(flowSkip.getConditionValue()), FlowSkip::getConditionValue, flowSkip.getConditionValue());
        return wrapper;
    }
}
