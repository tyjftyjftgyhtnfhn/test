package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 实例历史记录对象 flow_instance_his
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowInstanceHis extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 开始结点编码
     */
    private String flowFrom;

    /**
     * 目标结点编码
     */
    private String flowTo;

    /**
     * 开始流程名称
     */
    private String flowFromName;

    /**
     * 结束流程名称
     */
    private String flowToName;

    /**
     * 账号编码(只记录该流程审核时用的账户)
     */
    private String userCode;

    /**
     * 账号名称
     */
    private String userName;

    /**
     * 流程实例表
     */
    private Long instanceId;

    /**
     * 流程中间信息
     */
    private String message;

    /**
     * 跳转条件
     */
    private String conditionValue;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

}
