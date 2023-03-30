package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInstanceHis;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 实例历史记录Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceHisMapper extends BaseMapper<FlowInstanceHis> {
    List<FlowInstanceHis> queryByNewInstanceId(List<Long> instanceIds);

    List<FlowInstanceHis> queryByInstanceId(List<Long> instanceIds);
}
