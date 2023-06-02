package com.hh.flow.service;

import com.hh.flow.base.service.IFlowBaseService;
import com.hh.flow.domain.entity.FlowHisTask;

import java.util.List;

/**
 * 历史任务记录Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowHisTaskService extends IFlowBaseService<FlowHisTask> {
    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    @Deprecated
    List<FlowHisTask> queryByNewInstanceIds(List<Long> instanceIds);

    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    List<FlowHisTask> queryByInstanceIds(List<Long> instanceIds);

    /**
     * 根据instanceIds删除
     * @param instanceIds
     * @return
     */
    boolean deleteByInstanceIds(List<Long> instanceIds);

    /**
     * 获取已办最新任务
     * @param instanceIds
     * @return
     */
    List<FlowHisTask> donePage(List<Long> instanceIds);
}
