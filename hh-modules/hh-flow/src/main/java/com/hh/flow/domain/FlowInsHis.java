package com.hh.flow.domain;

import com.fasterxml.jackson.annotation.JsonFormat;

import java.util.Date;

/**
 * 实例历史记录对象 flow_instance_his
 *
 * @author hh
 * @date 2023-03-29
 */
public class FlowInsHis {
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /**
     * 流程实例表id
     */
    private Long instanceId;

    /**
     * 开始结点编码
     */
    private String nodeFrom;

    /**
     * 开始结点名称
     */
    private String nodeFromName;

    /**
     * 目标结点编码
     */
    private String nodeTo;

    /**
     * 结束结点名称
     */
    private String nodeToName;

    /**
     * 账号编码(只记录该流程审核时用的账户)
     */
    private String userCode;

    /**
     * 账号名称
     */
    private String userName;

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

    /** 创建者 */
    private String createBy;

    /** 创建时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    /** 更新者 */
    private String updateBy;

    /** 更新时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getInstanceId() {
        return instanceId;
    }

    public void setInstanceId(Long instanceId) {
        this.instanceId = instanceId;
    }

    public String getNodeFrom() {
        return nodeFrom;
    }

    public void setNodeFrom(String nodeFrom) {
        this.nodeFrom = nodeFrom;
    }

    public String getNodeFromName() {
        return nodeFromName;
    }

    public void setNodeFromName(String nodeFromName) {
        this.nodeFromName = nodeFromName;
    }

    public String getNodeTo() {
        return nodeTo;
    }

    public void setNodeTo(String nodeTo) {
        this.nodeTo = nodeTo;
    }

    public String getNodeToName() {
        return nodeToName;
    }

    public void setNodeToName(String nodeToName) {
        this.nodeToName = nodeToName;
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

    public String getCreateBy() {
        return createBy;
    }

    public void setCreateBy(String createBy) {
        this.createBy = createBy;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public String getUpdateBy() {
        return updateBy;
    }

    public void setUpdateBy(String updateBy) {
        this.updateBy = updateBy;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }
}
