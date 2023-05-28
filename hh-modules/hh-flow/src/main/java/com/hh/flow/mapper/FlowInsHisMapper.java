package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInsHis;
import com.hh.flow.orm.mapper.FlowBaseMapper;

import java.util.List;

/**
 * 实例历史记录Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInsHisMapper extends FlowBaseMapper<FlowInsHis> {
    List<FlowInsHis> queryByNewInstanceId(List<Long> instanceIds);

    List<FlowInsHis> queryByInstanceId(List<Long> instanceIds);

    /**
     * 根据instanceIds删除
     *
     * @param instanceIds 主键
     * @return 结果
     */
    int deleteByInstanceIds(List<Long> instanceIds);
}
