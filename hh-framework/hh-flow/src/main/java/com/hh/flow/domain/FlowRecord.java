package com.hh.flow.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.hh.excel.poi.annotation.Excel;
import com.hh.common.core.domain.BaseEntity;

/**
 * 流程记录对象 flow_record
 *
 * @author hh
 * @date 2023-03-29
 */
public class FlowRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 执行状态(0未执行,1已执行) */
    @Excel(name = "执行状态(0未执行,1已执行)")
    private Integer flowStatus;

    /** 开始结点编码 */
    @Excel(name = "开始结点编码")
    private String flowFrom;

    /** 目标结点编码 */
    @Excel(name = "目标结点编码")
    private String flowTo;

    /** 开始流程名称 */
    @Excel(name = "开始流程名称")
    private String flowFromName;

    /** 结束流程名称 */
    @Excel(name = "结束流程名称")
    private String flowToName;

    /** 账号角色编码(只记录该流程审核时用的角色) */
    @Excel(name = "账号角色编码(只记录该流程审核时用的角色)")
    private String userCode;

    /** 账号名称 */
    @Excel(name = "账号名称")
    private String userName;

    /** 动态流程表 */
    @Excel(name = "动态流程表")
    private Long flowableId;

    /** 流程中间信息 */
    @Excel(name = "流程中间信息")
    private String message;

    /** 跳转条件 */
    @Excel(name = "跳转条件")
    private String conditionValue;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    public void setFlowStatus(Integer flowStatus)
    {
        this.flowStatus = flowStatus;
    }

    public Integer getFlowStatus()
    {
        return flowStatus;
    }
    public void setFlowFrom(String flowFrom)
    {
        this.flowFrom = flowFrom;
    }

    public String getFlowFrom()
    {
        return flowFrom;
    }
    public void setFlowTo(String flowTo)
    {
        this.flowTo = flowTo;
    }

    public String getFlowTo()
    {
        return flowTo;
    }
    public void setFlowFromName(String flowFromName)
    {
        this.flowFromName = flowFromName;
    }

    public String getFlowFromName()
    {
        return flowFromName;
    }
    public void setFlowToName(String flowToName)
    {
        this.flowToName = flowToName;
    }

    public String getFlowToName()
    {
        return flowToName;
    }
    public void setUserCode(String userCode)
    {
        this.userCode = userCode;
    }

    public String getUserCode()
    {
        return userCode;
    }
    public void setUserName(String userName)
    {
        this.userName = userName;
    }

    public String getUserName()
    {
        return userName;
    }
    public void setFlowableId(Long flowableId)
    {
        this.flowableId = flowableId;
    }

    public Long getFlowableId()
    {
        return flowableId;
    }
    public void setMessage(String message)
    {
        this.message = message;
    }

    public String getMessage()
    {
        return message;
    }
    public void setConditionValue(String conditionValue)
    {
        this.conditionValue = conditionValue;
    }

    public String getConditionValue()
    {
        return conditionValue;
    }
    public void setDelFlag(String delFlag)
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag()
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("flowStatus", getFlowStatus())
            .append("flowFrom", getFlowFrom())
            .append("flowTo", getFlowTo())
            .append("flowFromName", getFlowFromName())
            .append("flowToName", getFlowToName())
            .append("userCode", getUserCode())
            .append("userName", getUserName())
            .append("flowableId", getFlowableId())
            .append("message", getMessage())
            .append("conditionValue", getConditionValue())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("delFlag", getDelFlag())
            .toString();
    }

}
