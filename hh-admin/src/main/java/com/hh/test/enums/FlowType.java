package com.hh.test.enums;

/**
 * @author minliuhua
 * @description: 流程类型枚举
 * @date: 2023/3/31 12:16
 */
public enum FlowType {
    /**
     * 请假流程
     */
    TEST_LEAVE_SERIAL1("leaveFlow-serial1", "请假流程-串行1"),
    TEST_LEAVE_SERIAL2("leaveFlow-serial2", "请假流程-串行2"),
    TEST_LEAVE_PARALLEL1("leaveFlow-parallel1", "请假流程-并行1"),
    TEST_LEAVE_PARALLEL2("leaveFlow-parallel2", "请假流程-并行2");

    private String key;
    private String value;

    FlowType(String key, String value) {
        this.key = key;
        this.value = value;
    }

    public String getKey() {
        return key;
    }

    public String getValue() {
        return value;
    }

    public static String getKeyByValue(String value) {
        for (FlowType item : FlowType.values()) {
            if (item.getValue().equals(value)) {
                return item.getKey();
            }
        }
        return null;
    }

    public static String getValueByKey(String key) {
        for (FlowType item : FlowType.values()) {
            if (item.getKey().equals(key)) {
                return item.getValue();
            }
        }
        return null;
    }
}
