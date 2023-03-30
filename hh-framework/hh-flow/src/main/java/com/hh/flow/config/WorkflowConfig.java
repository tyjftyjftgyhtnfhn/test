package com.hh.flow.config;


import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/**
 * @author minliuhua
 * @description: 流程
 * @date: 2023/3/30 14:54
 */
public class WorkflowConfig {
    private int order;

    private String flowName;

    // // TODO min 后面关联用户
    // private List<UserInfo> userCode;

    private List<HashMap<String, String>> conditionMapList = new ArrayList<HashMap<String, String>>();

    public List<HashMap<String, String>> getConditionMapList() {
        return conditionMapList;
    }

    public int getOrder() {
        return order;
    }

    public void setOrder(int order) {
        this.order = order;
    }

    public String getFlowName() {
        return flowName;
    }

    public void setFlowName(String flowName) {
        this.flowName = flowName;
    }

}
