package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.ArrayList;
import java.util.List;

/**
 * 流程节点对象 flow_point
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowPoint extends BaseEntity {
    private static final long serialVersionUID = 1L;
    /**
     * 右该节点延伸出去的跳转线
     */
    List<FlowLine> lineList = new ArrayList<FlowLine>();//跳转条件
    /**
     * 结点类型,0开始结点,1中间节点,2结束结点
     */
    private Integer pointType;
    /**
     * 流程id
     */
    private Long infoId;
    /**
     * 流程结点名称
     */
    private String pointName;
    /**
     * 流程结点编码   每个流程的pointCode是唯一的,即flowId+pointCode唯一,在数据库层面做了控制
     */
    private String pointCode;
    /**
     * 版本
     */
    private String version;

    /**.................................以下都是联表查询的字段............................................*/
    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

}
