package com.hh.flow.mapper;

import com.hh.flow.domain.FlowFlowable;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 动态流程Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowFlowableMapper extends BaseMapper<FlowFlowable> {

    public List<FlowFlowable> queryByidWithUpdateLock(List<Long> infoIds);
}
