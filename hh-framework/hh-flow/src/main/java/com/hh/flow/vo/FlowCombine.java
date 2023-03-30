package com.hh.flow.vo;


import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.domain.FlowSkip;
import com.hh.flow.domain.FlowNode;

import java.util.ArrayList;
import java.util.List;


/**
 * @author minliuhua
 * @description: 流程初始化数据集合
 * @date: 2023/3/30 14:27
 */
public class FlowCombine {
    /**
     * 所有的流程定义
     */
    private List<FlowDefinition> allDefinitions = new ArrayList<>();

    /**
     * 所有的流程结点
     */
    private List<FlowNode> allNodes = new ArrayList<>();

    /**
     * 所有的流程结点跳转关联
     */
    private List<FlowSkip> allSkips = new ArrayList<>();

    public List<FlowDefinition> getAllDefinitions() {
        return allDefinitions;
    }

    public void setAllDefinitions(List<FlowDefinition> allDefinitions) {
        this.allDefinitions = allDefinitions;
    }

    public List<FlowNode> getAllNodes() {
        return allNodes;
    }

    public void setAllNodes(List<FlowNode> allFlowNode) {
        this.allNodes = allFlowNode;
    }

    public List<FlowSkip> getAllSkips() {
        return allSkips;
    }

    public void setAllSkips(List<FlowSkip> allSkips) {
        this.allSkips = allSkips;
    }

}
