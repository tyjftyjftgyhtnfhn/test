package com.hh.flow.domain;

import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.BaseEntity;

/**
 * 动态流程对象 flow_flowable
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowFlowable extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 业务id */
    @Excel(name = "业务id")
    private String businessId;

    /** 流程状态编码 */
    @Excel(name = "流程状态编码")
    private String flowCode;

    /** 流程名称编码 */
    @Excel(name = "流程名称编码")
    private String flowName;

    /** 流程版本 */
    @Excel(name = "流程版本")
    private String flowVersion;

    /** 流程创建者编码 */
    @Excel(name = "流程创建者编码")
    private String userCode;

    /** 流程创建者 */
    @Excel(name = "流程创建者")
    private String userName;

    /** 对应flow_info表的id */
    @Excel(name = "对应flow_info表的id")
    private Long infoId;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
