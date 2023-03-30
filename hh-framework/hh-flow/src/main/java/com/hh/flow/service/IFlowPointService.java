package com.hh.flow.service;

import com.hh.flow.domain.FlowPoint;
import com.hh.mybatis.service.IBaseService;

import javax.validation.constraints.NotBlank;
import java.util.List;

/**
 * 流程节点Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowPointService extends IBaseService<FlowPoint> {
    /**
     * 根据流程编码获取开启的唯一流程的流程结点集合
     *
     * @param flowCode
     * @return
     */
    List<FlowPoint> queryNewVersionFlowPointByFlowCode(@NotBlank String flowCode);

    /**
     * 根据流程编码+版本号确定唯一的流程结点集合
     *
     * @param flowCode
     * @param version
     * @return
     */
    List<FlowPoint> queryFlowPointByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version);
}
