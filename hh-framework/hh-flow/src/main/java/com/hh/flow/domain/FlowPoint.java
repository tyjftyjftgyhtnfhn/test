package com.hh.flow.domain;

import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.BaseEntity;

/**
 * 流程节点对象 flow_point
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowPoint extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 结点类型,0开始结点,1中间节点,2结束结点 */
    @Excel(name = "结点类型,0开始结点,1中间节点,2结束结点")
    private Integer pointType;

    /** 流程id */
    @Excel(name = "流程id")
    private Long infoId;

    /** 流程结点名称 */
    @Excel(name = "流程结点名称")
    private String pointName;

    /** 流程结点编码 */
    @Excel(name = "流程结点编码")
    private String pointCode;

    /** 版本 */
    @Excel(name = "版本")
    private String version;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
