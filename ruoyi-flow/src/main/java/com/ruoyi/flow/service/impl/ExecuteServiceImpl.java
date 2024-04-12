package com.ruoyi.flow.service.impl;

import com.ruoyi.flow.mapper.WarmFlowMapper;
import com.ruoyi.flow.service.ExecuteService;
import com.warm.flow.core.entity.HisTask;
import com.warm.flow.core.entity.Task;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * @author minliuhua
 * @description: 流程执行serviceImpl
 * @date: 2023/5/29 13:09
 */
@Service
public class ExecuteServiceImpl implements ExecuteService {

    @Resource
    private WarmFlowMapper flowMapper;

    @Override
    public List<Task> toDoPage(Task task) {
        return flowMapper.toDoPage(task);
    }

    @Override
    public List<HisTask> donePage(HisTask hisTask) {
        return flowMapper.donePage(hisTask);
    }
}
