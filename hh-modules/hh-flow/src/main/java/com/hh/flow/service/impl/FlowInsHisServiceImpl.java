package com.hh.flow.service.impl;

import com.hh.flow.domain.FlowInsHis;
import com.hh.flow.mapper.FlowInsHisMapper;
import com.hh.flow.orm.service.impl.FlowBaseServiceImpl;
import com.hh.flow.service.IFlowInsHisService;
import com.hh.flow.utils.SqlHelper;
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
public class FlowInsHisServiceImpl extends FlowBaseServiceImpl<FlowInsHis> implements IFlowInsHisService {
    @Resource
    private FlowInsHisMapper insHisMapper;

    @Override
    public FlowInsHisMapper getBaseMapper() {
        return insHisMapper;
    }

    @Override
    public List<FlowInsHis> queryByNewInstanceId(List<Long> instanceIds) {
        return insHisMapper.queryByNewInstanceId(instanceIds);
    }

    @Override
    public List<FlowInsHis> queryByInstanceId(List<Long> instanceIds) {
        return insHisMapper.queryByInstanceId(instanceIds);
    }

    @Override
    public boolean deleteByInstanceIds(List<Long> instanceIds) {
        return SqlHelper.retBool(insHisMapper.deleteByInstanceIds(instanceIds));
    }

}
