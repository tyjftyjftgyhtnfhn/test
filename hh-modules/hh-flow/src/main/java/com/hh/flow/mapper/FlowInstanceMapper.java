package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInstance;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 流程实例Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceMapper extends BaseMapper<FlowInstance, Long> {

    List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds);

    /**
     * 获取流程实例
     * @param flowInstance
     * @return
     */
    List<FlowInstance> getList(FlowInstance flowInstance);
}
