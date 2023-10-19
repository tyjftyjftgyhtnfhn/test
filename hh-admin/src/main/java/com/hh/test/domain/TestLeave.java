package com.hh.test.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import com.hh.flow.domain.Flow;
import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Table;
import lombok.Data;
import lombok.EqualsAndHashCode;

import javax.validation.constraints.NotNull;
import java.util.Date;

/**
 * OA 请假申请对象 test_leave
 *
 * @author hh
 * @date 2023-04-09
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Table(value = "test_leave")
public class TestLeave extends BaseEntity implements Flow {
    private static final long serialVersionUID = 1L;

    /**
     * 请假类型
     */
    @NotNull(message = "请假类型不能为空")
    @Excel(name = "请假类型")
    private Integer type;

    /**
     * 请假原因
     */
    private String reason;

    /**
     * 开始时间
     */
    @NotNull(message = "开始时间不能为空")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /**
     * 结束时间
     */
    @NotNull(message = "结束时间不能为空")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    /**
     * 请假天数
     */
    @NotNull(message = "请假天数不能为空")
    @Excel(name = "请假天数")
    private Integer day;

    /**
     * 流程实例的编号
     */
    private Long instanceId;

    /**
     * 流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）
     */
    @Excel(name = "流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）")
    private Integer flowStatus;
    /**
     * 节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）
     */
    private String nodeCode;

    /**
     * 流程节点名称
     */
    @Excel(name = "流程节点名称")
    private String nodeName;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    @Column(isLogicDelete = true)
    private String delFlag;

}
