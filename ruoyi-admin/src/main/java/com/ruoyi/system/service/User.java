package com.ruoyi.system.service;

import org.springframework.stereotype.Component;

/**
 * 用户类
 */
@Component("user")
public class User {

    /**
     * 条件表达式spel
     * @return
     */
    public boolean eval() {
        return true;
    }

    /**
     * 办理人变量表达式spel
     * @return
     */
    public String evalVar() {
        return "101";
    }
}