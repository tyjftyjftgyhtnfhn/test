package com.hh.flow.domain;

import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.BaseEntity;

/**
 * 结点跳转关联对象 flow_line
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowLine extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long infoId;

    /** 结点id */
    @Excel(name = "结点id")
    private Long pointId;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private String nowPointCode;

    /** 角色编码(该节点能被哪些角色审核) */
    @Excel(name = "角色编码(该节点能被哪些角色审核)")
    private String userCode;

    /** 角色名称 */
    @Excel(name = "角色名称")
    private String userName;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private String nextPointCode;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private String conditionValue;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
