package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInsHis;
import com.mybatisflex.core.BaseMapper;

import java.util.List;

/**
 * 实例历史记录Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInsHisMapper extends BaseMapper<FlowInsHis> {
    List<FlowInsHis> queryByNewInstanceId(List<Long> instanceIds);

    List<FlowInsHis> queryByInstanceId(List<Long> instanceIds);
}
