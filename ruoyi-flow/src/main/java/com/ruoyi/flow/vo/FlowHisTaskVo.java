package com.ruoyi.flow.vo;

import com.warm.flow.core.entity.User;
import com.warm.flow.orm.entity.FlowHisTask;

import java.util.List;

/**
 * 历史任务记录vo
 *
 * @author warm
 */
public class FlowHisTaskVo extends FlowHisTask {

    /**
     * 已审批人/转办人/委托人
     */
    private String approver;

    /**
     * 被转办人/被委托人
     */
    private String operator;

    /**
     * 协作类型
     */
    private String typeName;

    /**
     * 流程权限人
     */
    private List<User> userList;


    public String getApprover() {
        return approver;
    }

    public FlowHisTaskVo setApprover(String approver) {
        this.approver = approver;
        return this;
    }

    public String getOperator() {
        return operator;
    }

    public FlowHisTaskVo setOperator(String operator) {
        this.operator = operator;
        return this;
    }

    public String getTypeName() {
        return typeName;
    }

    public FlowHisTaskVo setTypeName(String typeName) {
        this.typeName = typeName;
        return this;
    }

    public List<User> getUserList() {
        return userList;
    }

    public FlowHisTaskVo setUserList(List<User> userList) {
        this.userList = userList;
        return this;
    }
}
