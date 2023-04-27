package com.hh.flow.service;

import com.hh.flow.domain.FlowNode;
import com.hh.mybatis.service.IBaseService;

import javax.validation.constraints.NotBlank;
import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * 流程结点Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowNodeService extends IBaseService<FlowNode, Long> {
    /**
     * 根据流程编码获取开启的唯一流程的流程结点集合
     *
     * @param flowCode
     * @return
     */
    List<FlowNode> queryNewVersionFlowNodeByFlowCode(@NotBlank String flowCode);

    /**
     * 根据流程编码+版本号确定唯一的流程结点集合
     *
     * @param flowCode
     * @param version
     * @return
     */
    List<FlowNode> queryFlowNodeByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version);

    /**
     * 根据definitionId删除
     *
     * @param definitionId 需要删除的definitionId
     * @return 结果
     */
    int deleteByDefinitionId(Long definitionId);
}
