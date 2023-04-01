package com.hh.test.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * OA 请假申请对象 test_leave
 *
 * @author hh
 * @date 2023-04-02
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class TestLeave extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 请假类型 */
    @Excel(name = "请假类型")
    private Integer type;

    /** 请假原因 */
    private String reason;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** 请假天数 */
    @Excel(name = "请假天数")
    private Integer day;

    /** 流程实例的编号 */
    private String instanceId;

    /** 流程状态 */
    @Excel(name = "流程状态")
    private Integer flowStatus;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
