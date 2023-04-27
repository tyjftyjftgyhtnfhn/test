package com.hh.flow.mapper;

import com.hh.flow.domain.FlowNode;
import com.hh.mybatis.mapper.BaseMapper;

import javax.validation.constraints.NotBlank;
import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * 流程结点Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowNodeMapper extends BaseMapper<FlowNode, Long> {
    List<FlowNode> queryNewVersionFlowNodeByFlowCode(String flowCode);

    List<FlowNode> queryFlowNodeByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version);

    /**
     * 根据definitionId删除
     *
     * @param definitionId 需要删除的definitionId
     * @return 结果
     */
    int deleteByDefinitionId(Long definitionId);
}
