package com.hh.flow.mapper;

import com.hh.flow.domain.FlowDefinition;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 流程定义Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowDefinitionMapper extends BaseMapper<FlowDefinition> {
    List<FlowDefinition> queryByCodeList(List<String> flowCodeList);

    void closeFlowByCodeList(List<String> flowCodeList);
}
