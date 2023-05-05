package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInstance;
import com.mybatisflex.core.BaseMapper;
import com.mybatisflex.core.query.QueryWrapper;

import java.util.List;

import static com.hh.flow.domain.tables.FlowDefinitionTableDef.flow_definition;
import static com.hh.flow.domain.tables.FlowInstanceTableDef.flow_instance;

/**
 * 流程实例Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInstanceMapper extends BaseMapper<FlowInstance> {

    List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds);

}
