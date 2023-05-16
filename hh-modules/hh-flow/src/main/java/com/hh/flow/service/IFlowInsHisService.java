package com.hh.flow.service;

import com.hh.flow.domain.FlowInsHis;
import com.hh.flow.orm.service.IFlowBaseService;

import java.util.List;

/**
 * 实例历史记录Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowInsHisService extends IFlowBaseService<FlowInsHis> {
    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    @Deprecated
    List<FlowInsHis> queryByNewInstanceId(List<Long> instanceIds);

    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    List<FlowInsHis> queryByInstanceId(List<Long> instanceIds);

    /**
     * 根据instanceIds删除
     * @param instanceIds
     * @return
     */
    boolean deleteByInstanceIds(List<Long> instanceIds);
}
