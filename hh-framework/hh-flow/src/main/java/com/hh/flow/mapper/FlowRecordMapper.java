package com.hh.flow.mapper;

import com.hh.flow.domain.FlowRecord;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 流程记录Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowRecordMapper extends BaseMapper<FlowRecord> {
    public List<FlowRecord> queryByNewesFlowIds(List<Long> flowableIds);

    public List<FlowRecord> queryByFlowableId(List<Long> flowableIds);
}
