package com.hh.flow.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.flow.mapper.FlowPointMapper;
import com.hh.flow.domain.FlowPoint;
import com.hh.flow.service.IFlowPointService;

import javax.annotation.Resource;

/**
 * 流程节点Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowPointServiceImpl extends BaseServiceImpl<FlowPoint> implements IFlowPointService
{
    @Resource
    private FlowPointMapper flowPointMapper;

    @Override
    public FlowPointMapper getBaseMapper() {
        return flowPointMapper;
    }
}
