package com.hh.flow.domain;

import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.BaseEntity;

/**
 * 流程对象 flow_info
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowInfo extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 流程编码 */
    @Excel(name = "流程编码")
    private String flowCode;

    /** 流程名称 */
    @Excel(name = "流程名称")
    private String flowName;

    /** 流程版本 */
    @Excel(name = "流程版本")
    private String version;

    /** 是否删除(0未删除,1已删除) */
    @Excel(name = "是否删除(0未删除,1已删除)")
    private Integer isDelete;

    /** 是否开启流程(0未开启,1开启) */
    @Excel(name = "是否开启流程(0未开启,1开启)")
    private Integer isPublish;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
