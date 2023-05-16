package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInstance;
import com.hh.flow.orm.mapper.FlowBaseMapper;

import java.util.List;

/**
 * 流程实例Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceMapper extends FlowBaseMapper<FlowInstance> {

    List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds);

    /**
     * 获取代办任务
     * @param flowInstance
     * @return
     */
    List<FlowInstance> toDoList(FlowInstance flowInstance);

    /**
     * 获取已办任务
     * @param flowInstance
     * @return
     */
    List<FlowInstance> doneList(FlowInstance flowInstance);
}
