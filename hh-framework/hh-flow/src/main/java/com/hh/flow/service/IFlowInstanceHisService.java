package com.hh.flow.service;

import com.hh.flow.domain.FlowInstanceHis;
import com.hh.mybatis.service.IBaseService;

import java.util.List;

/**
 * 实例历史记录Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowInstanceHisService extends IBaseService<FlowInstanceHis> {
    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    @Deprecated
    List<FlowInstanceHis> queryByNewInstanceId(List<Long> instanceIds);

    /**
     * 根据instanceIds查询出流程相关的记录(根据时间逆序)
     *
     * @param instanceIds
     * @return
     */
    List<FlowInstanceHis> queryByInstanceId(List<Long> instanceIds);
}
