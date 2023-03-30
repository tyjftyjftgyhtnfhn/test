package com.hh.flow.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.flow.mapper.FlowRecordMapper;
import com.hh.flow.domain.FlowRecord;
import com.hh.flow.service.IFlowRecordService;

import javax.annotation.Resource;

/**
 * 流程记录Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowRecordServiceImpl extends BaseServiceImpl<FlowRecord> implements IFlowRecordService
{
    @Resource
    private FlowRecordMapper flowRecordMapper;

    @Override
    public FlowRecordMapper getBaseMapper() {
        return flowRecordMapper;
    }
}
