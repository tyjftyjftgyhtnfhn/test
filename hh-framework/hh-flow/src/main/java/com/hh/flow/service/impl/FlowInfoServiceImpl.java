package com.hh.flow.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.flow.mapper.FlowInfoMapper;
import com.hh.flow.domain.FlowInfo;
import com.hh.flow.service.IFlowInfoService;

import javax.annotation.Resource;

/**
 * 流程Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInfoServiceImpl extends BaseServiceImpl<FlowInfo> implements IFlowInfoService
{
    @Resource
    private FlowInfoMapper flowInfoMapper;

    @Override
    public FlowInfoMapper getBaseMapper() {
        return flowInfoMapper;
    }
}
