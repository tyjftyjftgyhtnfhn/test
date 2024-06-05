package com.ruoyi.flow.vo;

import com.warm.flow.core.entity.User;
import com.warm.flow.orm.entity.FlowTask;

import java.util.List;

/**
 * 待办任务vo
 *
 * @author warm
 */
public class FlowTaskVo extends FlowTask {

    /**
     * 计划审批人
     */
    private String approver;

    /**
     * 转办人
     */
    private String transferredBy;

    /**
     * 委派人
     */
    private String delegate;

    /**
     * 委派人
     */
    private String flowStatus;

    /**
     * 流程权限人
     */
    private List<User> userList;

    public String getApprover() {
        return approver;
    }

    public FlowTaskVo setApprover(String approver) {
        this.approver = approver;
        return this;
    }

    public String getTransferredBy() {
        return transferredBy;
    }

    public FlowTaskVo setTransferredBy(String transferredBy) {
        this.transferredBy = transferredBy;
        return this;
    }

    public String getDelegate() {
        return delegate;
    }

    public FlowTaskVo setDelegate(String delegate) {
        this.delegate = delegate;
        return this;
    }

    public List<User> getUserList() {
        return userList;
    }

    public FlowTaskVo setUserList(List<User> userList) {
        this.userList = userList;
        return this;
    }

    public String getFlowStatus() {
        return flowStatus;
    }

    public FlowTaskVo setFlowStatus(String flowStatus) {
        this.flowStatus = flowStatus;
        return this;
    }
}
