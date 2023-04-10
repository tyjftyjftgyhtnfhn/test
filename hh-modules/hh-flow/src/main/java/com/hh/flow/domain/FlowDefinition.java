package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.List;

/**
 * 流程定义对象 flow_definition
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowDefinition extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 流程编码
     */
    private String flowCode;

    /**
     * 流程名称
     */
    private String flowName;

    /**
     * 流程版本
     */
    private String version;

    /**
     * 是否开启流程(0未开启,1开启)
     */
    private Integer isPublish;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

    private List<FlowNode> nodeList;

}
