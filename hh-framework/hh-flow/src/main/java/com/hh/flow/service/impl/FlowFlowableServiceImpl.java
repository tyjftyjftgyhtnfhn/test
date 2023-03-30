package com.hh.flow.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.flow.mapper.FlowFlowableMapper;
import com.hh.flow.domain.FlowFlowable;
import com.hh.flow.service.IFlowFlowableService;

import javax.annotation.Resource;

/**
 * 动态流程Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowFlowableServiceImpl extends BaseServiceImpl<FlowFlowable> implements IFlowFlowableService
{
    @Resource
    private FlowFlowableMapper flowFlowableMapper;

    @Override
    public FlowFlowableMapper getBaseMapper() {
        return flowFlowableMapper;
    }
}
