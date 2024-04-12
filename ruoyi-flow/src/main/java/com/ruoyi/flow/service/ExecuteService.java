package com.ruoyi.flow.service;

import com.warm.flow.core.entity.HisTask;
import com.warm.flow.core.entity.Task;

import java.util.List;

/**
 * @author minliuhua
 * @description: 流程执行service
 * @date: 2023/5/29 13:09
 */
public interface ExecuteService {

    /**
     * 分页查询待办任务
     *
     * @param task 条件实体
     * @return
     */
    List<Task> toDoPage(Task task);

    /**
     * 获取已办任务
     *
     * @param hisTask
     * @return
     */
    List<HisTask> donePage(HisTask hisTask);
}
