package com.hh.flow.enums;

/**
 * @author minliuhua
 * @description: 流程枚举
 * @date: 2023/3/30 15:24
 */
public enum FlowCodeEnum {
    testflow("testflow" , "月度任务流程"),
    projectFlow("projectFlow" , "工程评审流程"),
    testflow3("testflow" , "年度计划流程");


    private String value;
    private String text;

    private FlowCodeEnum(String value, String text) {
        this.value = value;
        this.text = text;
    }

    public static String ofText(String text) {
        for (FlowCodeEnum item : FlowCodeEnum.values()) {
            if (item.getText().equals(text)) {
                return item.getValue();
            }
        }
        return null;
    }

    public static String ofValue(String value) {
        for (FlowCodeEnum item : FlowCodeEnum.values()) {
            if (item.getValue().equals(value)) {
                return item.getText();
            }
        }
        return null;
    }

    public String getText() {
        return text;
    }

    public String getValue() {
        return value;
    }

}
