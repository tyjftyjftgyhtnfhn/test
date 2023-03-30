package com.hh.flow.service;

import com.hh.flow.domain.FlowRecord;
import com.hh.mybatis.service.IBaseService;

import java.util.List;

/**
 * 流程记录Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowRecordService extends IBaseService<FlowRecord> {
    /**
     * 根据flowableIds查询出流程相关的记录(根据时间逆序)
     *
     * @param flowableIds
     * @return
     */
    @Deprecated
    List<FlowRecord> queryByNewesFlowIds(List<Long> flowableIds);

    /**
     * 根据flowableIds查询出流程相关的记录(根据时间逆序)
     *
     * @param flowableIds
     * @return
     */
    List<FlowRecord> queryByFlowableId(List<Long> flowableIds);
}
