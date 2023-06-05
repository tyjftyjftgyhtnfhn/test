package com.hh.flow.service;

import com.monkey.flow.domain.entity.FlowHisTask;
import com.monkey.flow.domain.entity.FlowInstance;

import java.util.List;

/**
 * @description:  流程实例service
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */
public interface FlowExecuteService {

    /**
     * 办理
     * @param id
     * @param conditionValue
     * @param message
     * @return
     */
    Boolean handle(Long id, String conditionValue, String message);

    /**
     * 获取代办任务
     * @param flowInstance
     * @return
     */
    List<FlowInstance> toDoList(FlowInstance flowInstance);

    /**
     * 获取已办实例
     * @param flowInstance
     * @return
     */
    List<FlowHisTask> doneList(FlowInstance flowInstance);
}
