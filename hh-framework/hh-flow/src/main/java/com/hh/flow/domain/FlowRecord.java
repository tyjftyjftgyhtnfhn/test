package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 流程记录对象 flow_record
 *
 * @author hh
 * @date 2023-03-29
 */
public class FlowRecord extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 执行状态,0未执行,1已执行 设计和之前不一样了，这个字段，其实并没有用
     */
    private Integer flowStatus;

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
     * 账号角色编码(只记录该流程审核时用的角色)
     */
    private String userCode;

    /**
     * 账号名称
     */
    private String userName;

    /**
     * 动态流程表
     */
    private Long flowableId;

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

    public Integer getFlowStatus() {
        return flowStatus;
    }

    public void setFlowStatus(Integer flowStatus) {
        this.flowStatus = flowStatus;
    }

    public String getFlowFrom() {
        return flowFrom;
    }

    public void setFlowFrom(String flowFrom) {
        this.flowFrom = flowFrom;
    }

    public String getFlowTo() {
        return flowTo;
    }

    public void setFlowTo(String flowTo) {
        this.flowTo = flowTo;
    }

    public String getFlowFromName() {
        return flowFromName;
    }

    public void setFlowFromName(String flowFromName) {
        this.flowFromName = flowFromName;
    }

    public String getFlowToName() {
        return flowToName;
    }

    public void setFlowToName(String flowToName) {
        this.flowToName = flowToName;
    }

    public String getUserCode() {
        return userCode;
    }

    public void setUserCode(String userCode) {
        this.userCode = userCode;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public Long getFlowableId() {
        return flowableId;
    }

    public void setFlowableId(Long flowableId) {
        this.flowableId = flowableId;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getConditionValue() {
        return conditionValue;
    }

    public void setConditionValue(String conditionValue) {
        this.conditionValue = conditionValue;
    }

    public String getDelFlag() {
        return delFlag;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id" , getId())
                .append("flowStatus" , getFlowStatus())
                .append("flowFrom" , getFlowFrom())
                .append("flowTo" , getFlowTo())
                .append("flowFromName" , getFlowFromName())
                .append("flowToName" , getFlowToName())
                .append("userCode" , getUserCode())
                .append("userName" , getUserName())
                .append("flowableId" , getFlowableId())
                .append("message" , getMessage())
                .append("conditionValue" , getConditionValue())
                .append("createBy" , getCreateBy())
                .append("createTime" , getCreateTime())
                .append("updateBy" , getUpdateBy())
                .append("updateTime" , getUpdateTime())
                .append("delFlag" , getDelFlag())
                .toString();
    }

}
