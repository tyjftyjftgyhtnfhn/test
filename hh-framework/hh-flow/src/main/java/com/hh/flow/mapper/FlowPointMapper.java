package com.hh.flow.mapper;

import com.hh.flow.domain.FlowPoint;
import com.hh.mybatis.mapper.BaseMapper;

import javax.validation.constraints.NotBlank;
import java.util.List;

/**
 * 流程节点Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowPointMapper extends BaseMapper<FlowPoint> {
    public List<FlowPoint> queryNewVersionFlowPointByFlowCode(String flowCode);

    public List<FlowPoint> queryFlowPointByFlowCodeAndVersion(@NotBlank String flowCode, @NotBlank String version);
}
