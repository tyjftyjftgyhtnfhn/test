package com.hh.flow.service;

import com.hh.flow.domain.entity.FlowHisTask;
import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.domain.dto.PageResult;
import com.hh.flow.base.service.IFlowBaseService;

import java.util.List;

/**
 * 流程实例Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowInstanceService extends IFlowBaseService<FlowInstance> {

    /**
     * 根据id集合进行查询 行锁
     *
     * @param definitionIds
     * @return
     */
    List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds);

    /**
     * 分页查询代办任务
     * @param flowInstance
     * @return
     */
    PageResult<FlowInstance> toDoPage(FlowInstance flowInstance);

    /**
     * 分页查询已办任务
     * @param flowInstance
     * @return
     */
    PageResult<FlowHisTask> donePage(FlowInstance flowInstance);
}
