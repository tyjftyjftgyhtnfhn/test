package com.ruoyi.flow.vo;

import com.warm.flow.orm.entity.FlowHisTask;

/**
 * 历史任务记录vo
 *
 * @author warm
 */
public class FlowHisTaskVo extends FlowHisTask {

    /**
     * 该历史任务，对应当然任务名称
     */
    private String insNodeName;

    /**
     * 业务详情
     */
    private TestLeaveVo testLeaveVo;

    public String getInsNodeName() {
        return insNodeName;
    }

    public FlowHisTaskVo setInsNodeName(String insNodeName) {
        this.insNodeName = insNodeName;
        return this;
    }

    public TestLeaveVo getTestLeaveVo() {
        return testLeaveVo;
    }

    public FlowHisTaskVo setTestLeaveVo(TestLeaveVo testLeaveVo) {
        this.testLeaveVo = testLeaveVo;
        return this;
    }
}
