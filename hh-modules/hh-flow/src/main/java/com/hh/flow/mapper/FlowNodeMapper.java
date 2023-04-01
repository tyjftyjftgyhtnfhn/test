package com.hh.flow.mapper;

import com.hh.flow.domain.FlowNode;
import com.hh.mybatis.mapper.BaseMapper;

import javax.validation.constraints.NotBlank;
import java.util.List;

/**
 * 流程结点Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowNodeMapper extends BaseMapper<FlowNode> {
    List<FlowNode> queryNewVersionFlowPointByFlowCode(String flowCode);

    List<FlowNode> queryFlowPointByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version);
}
