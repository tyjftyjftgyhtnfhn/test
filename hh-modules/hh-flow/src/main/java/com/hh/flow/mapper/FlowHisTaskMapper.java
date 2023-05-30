package com.hh.flow.mapper;

import com.hh.flow.domain.FlowHisTask;
import com.hh.flow.orm.mapper.FlowBaseMapper;

import java.util.List;

/**
 * 历史任务记录Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowHisTaskMapper extends FlowBaseMapper<FlowHisTask> {
    List<FlowHisTask> queryByNewInstanceId(List<Long> instanceIds);

    List<FlowHisTask> queryByInstanceId(List<Long> instanceIds);

    /**
     * 根据instanceIds删除
     *
     * @param instanceIds 主键
     * @return 结果
     */
    int deleteByInstanceIds(List<Long> instanceIds);
}
