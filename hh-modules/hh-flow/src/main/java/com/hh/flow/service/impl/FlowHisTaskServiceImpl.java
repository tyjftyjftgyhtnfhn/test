package com.hh.flow.service.impl;

import com.hh.flow.base.service.impl.FlowBaseServiceImpl;
import com.hh.flow.domain.entity.FlowHisTask;
import com.hh.flow.mapper.FlowHisTaskMapper;
import com.hh.flow.service.IFlowHisTaskService;
import com.hh.flow.utils.SqlHelper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 历史任务记录Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowHisTaskServiceImpl extends FlowBaseServiceImpl<FlowHisTask> implements IFlowHisTaskService {
    @Resource
    private FlowHisTaskMapper hisTaskMapper;

    @Override
    public FlowHisTaskMapper getBaseMapper() {
        return hisTaskMapper;
    }

    @Override
    public List<FlowHisTask> queryByNewInstanceIds(List<Long> instanceIds) {
        return hisTaskMapper.queryByNewInstanceIds(instanceIds);
    }

    @Override
    public List<FlowHisTask> queryByInstanceIds(List<Long> instanceIds) {
        return hisTaskMapper.queryByInstanceIds(instanceIds);
    }

    @Override
    public boolean deleteByInstanceIds(List<Long> instanceIds) {
        return SqlHelper.retBool(hisTaskMapper.deleteByInstanceIds(instanceIds));
    }

    @Override
    public List<FlowHisTask> donePage(List<Long> instanceIds){
        return hisTaskMapper.donePage(instanceIds);
    }

}
