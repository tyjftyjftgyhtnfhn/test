package com.hh.flow.service.impl;

import com.hh.flow.domain.FlowInstanceHis;
import com.hh.flow.mapper.FlowInstanceHisMapper;
import com.hh.flow.service.IFlowInstanceHisService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 实例历史记录Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInstanceHisServiceImpl extends BaseServiceImpl<FlowInstanceHis> implements IFlowInstanceHisService {
    @Resource
    private FlowInstanceHisMapper instanceHisMapper;

    @Override
    public FlowInstanceHisMapper getBaseMapper() {
        return instanceHisMapper;
    }

    @Override
    public List<FlowInstanceHis> queryByNewInstanceId(List<Long> instanceIds) {
        return instanceHisMapper.queryByNewInstanceId(instanceIds);
    }

    @Override
    public List<FlowInstanceHis> queryByInstanceId(List<Long> instanceIds) {
        return instanceHisMapper.queryByInstanceId(instanceIds);
    }
}
