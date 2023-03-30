package com.hh.flow.enums;

public enum FlowVersionEnum {
    one("1.0" , "1.0"),
    two("2.0" , "2.0"),
    three("3.0" , "3.0");

    private String value;
    private String text;

    private FlowVersionEnum(String value, String text) {
        this.value = value;
        this.text = text;
    }

    public static String ofText(String text) {
        for (FlowVersionEnum item : FlowVersionEnum.values()) {
            if (item.getText().equals(text)) {
                return item.getValue();
            }
        }
        return null;
    }

    public static String ofValue(String value) {
        for (FlowVersionEnum item : FlowVersionEnum.values()) {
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
