package com.hh.flow.mapper;

import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.base.mapper.FlowBaseMapper;

import java.util.List;

/**
 * 流程实例Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceMapper extends FlowBaseMapper<FlowInstance> {

    List<FlowInstance> queryByidWithUpdateLock(List<Long> instanceIds);

    /**
     * 获取代办任务
     * @param flowInstance
     * @return
     */
    List<FlowInstance> toDoPage(FlowInstance flowInstance);

    /**
     * 获取代办任务数量
     * @param flowInstance
     * @return
     */
    Long selectToDoCount(FlowInstance flowInstance);

    /**
     * 获取已办实例
     * @param flowInstance
     * @return
     */
    List<FlowInstance> donePage(FlowInstance flowInstance);

    /**
     * 获取已办实例数量
     * @param flowInstance
     * @return
     */
    Long selectDoneCount(FlowInstance flowInstance);

}
