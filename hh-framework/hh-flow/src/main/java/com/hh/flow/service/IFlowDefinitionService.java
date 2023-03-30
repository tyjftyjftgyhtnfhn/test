package com.hh.flow.service;

import com.hh.flow.domain.FlowDefinition;
import com.hh.mybatis.service.IBaseService;

import java.util.List;

/**
 * 流程定义Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowDefinitionService extends IBaseService<FlowDefinition> {
    List<FlowDefinition> queryByCodeList(List<String> flowCodeList);

    void closeFlowByCodeList(List<String> flowCodeList);
}
