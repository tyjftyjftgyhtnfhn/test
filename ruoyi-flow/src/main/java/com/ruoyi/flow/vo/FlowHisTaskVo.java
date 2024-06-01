package com.ruoyi.flow.vo;

import com.warm.flow.orm.entity.FlowHisTask;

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
    private String collaborator;

    /**
     * 协作人(只有转办、会签、票签、委派)
     */
    private String typeName;

    /**
     * 该历史任务，对应当然任务名称
     */
    private String insNodeName;


    public String getApprover() {
        return approver;
    }

    public FlowHisTaskVo setApprover(String approver) {
        this.approver = approver;
        return this;
    }

    public String getCollaborator() {
        return collaborator;
    }

    public FlowHisTaskVo setCollaborator(String collaborator) {
        this.collaborator = collaborator;
        return this;
    }

    public String getTypeName() {
        return typeName;
    }

    public FlowHisTaskVo setTypeName(String typeName) {
        this.typeName = typeName;
        return this;
    }

    public String getInsNodeName() {
        return insNodeName;
    }

    public FlowHisTaskVo setInsNodeName(String insNodeName) {
        this.insNodeName = insNodeName;
        return this;
    }
}
