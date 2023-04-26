package com.hh.test.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.excel.poi.annotation.Excel;
import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.provider.Entity;
import lombok.Data;
import lombok.EqualsAndHashCode;
import javax.validation.constraints.*;
import com.hh.common.core.domain.BaseEntity;

/**
 * OA 请假申请对象 test_leave
 *
 * @author hh
 * @date 2023-04-09
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Entity.Table(value = "test_leave")
public class TestLeave extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 请假类型 */
    @NotNull(message = "请假类型不能为空")
    @Excel(name = "请假类型")
    private Integer type;

    /** 请假原因 */
    private String reason;

    /** 开始时间 */
    @NotNull(message = "开始时间不能为空")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /** 结束时间 */
    @NotNull(message = "结束时间不能为空")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    /** 请假天数 */
    @NotNull(message = "请假天数不能为空")
    @Excel(name = "请假天数")
    private Integer day;

    /** 流程实例的编号 */
    private String instanceId;

    /** 流程状态（0待审批 1审批中 2审批结束） */
    @Excel(name = "流程状态（0待审批 1审批中 2审批结束）")
    private Integer flowStatus;

    /** 删除标志（0代表存在 2代表删除） */
    /** 删除标志（0代表存在 2代表删除） */
    @LogicalColumn(delete = "2")
    @Entity.Column(updatable = false, insertable = false)
    private String delFlag;

}
