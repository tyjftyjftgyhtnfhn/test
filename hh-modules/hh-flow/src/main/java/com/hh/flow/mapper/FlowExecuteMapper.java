package com.hh.flow.mapper;

import com.monkey.flow.domain.entity.FlowHisTask;
import com.monkey.flow.domain.entity.FlowInstance;
import org.apache.ibatis.annotations.Update;

import java.util.List;

/**
 * @description:  流程mapper
 * @author minliuhua
 * @date: 2023/5/29 13:45
 */
public interface FlowExecuteMapper {

    /**
     * 更新业务表状态
     * @param flowInstance
     * @return
     */
    @Update("update  ${ext} set flow_status=#{flowStatus}, node_type=#{nodeType} where id=#{businessId}")
    public int updateStatus(FlowInstance flowInstance);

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
    List<FlowInstance> doneList(FlowInstance flowInstance);

    /**
     * 获取已办最新任务
     * @param instanceIds
     * @return
     */
    List<FlowHisTask> hisTaskList(List<Long> instanceIds);
}
