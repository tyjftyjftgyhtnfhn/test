package com.hh.flow.mapper;

import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.base.mapper.FlowBaseMapper;

import java.util.List;

/**
 * 流程实例Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceMapper extends FlowBaseMapper<FlowInstance> {

    List<FlowInstance> queryByidWithUpdateLock(List<Long> instanceIds);

}
