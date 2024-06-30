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

    public String getInsNodeName() {
        return insNodeName;
    }

    public FlowHisTaskVo setInsNodeName(String insNodeName) {
        this.insNodeName = insNodeName;
        return this;
    }

}
