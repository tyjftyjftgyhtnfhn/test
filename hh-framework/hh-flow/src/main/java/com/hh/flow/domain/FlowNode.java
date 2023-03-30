package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.ArrayList;
import java.util.List;

/**
 * 流程结点对象 flow_node
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowNode extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 结点类型,0开始结点,1中间结点,2结束结点
     */
    private Integer nodeType;
    /**
     * 流程id
     */
    private Long definitionId;
    /**
     * 流程结点名称
     */
    private String nodeName;
    /**
     * 流程结点编码   每个流程的pointCode是唯一的,即flowId+pointCode唯一,在数据库层面做了控制
     */
    private String nodeCode;
    /**
     * 版本
     */
    private String version;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

    /**.................................以下都是联表查询的字段............................................*/

    /**
     * 右该结点延伸出去的跳转线
     */
    List<FlowSkip> lineList = new ArrayList<FlowSkip>();//跳转条件

}
