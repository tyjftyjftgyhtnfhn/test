package com.hh.flow.vo;


import com.hh.flow.domain.FlowInfo;
import com.hh.flow.domain.FlowLine;
import com.hh.flow.domain.FlowPoint;

import java.util.ArrayList;
import java.util.List;


/**
 * @author minliuhua
 * @description: 流程初始化数据集合
 * @date: 2023/3/30 14:27
 */
public class FlowCombine {
    /**
     * 所有的流程
     */
    private List<FlowInfo> allFlow = new ArrayList<>();

    /**
     * 所有的流程结点
     */
    private List<FlowPoint> allPoint = new ArrayList<>();

    /**
     * 所有的流程连线
     */
    private List<FlowLine> allLine = new ArrayList<>();

    public List<FlowInfo> getAllFlow() {
        return allFlow;
    }

    public void setAllFlow(List<FlowInfo> allFlow) {
        this.allFlow = allFlow;
    }

    public List<FlowPoint> getAllPoint() {
        return allPoint;
    }

    public void setAllPoint(List<FlowPoint> allPoint) {
        this.allPoint = allPoint;
    }

    public List<FlowLine> getAllLine() {
        return allLine;
    }

    public void setAllLine(List<FlowLine> allLine) {
        this.allLine = allLine;
    }

}
