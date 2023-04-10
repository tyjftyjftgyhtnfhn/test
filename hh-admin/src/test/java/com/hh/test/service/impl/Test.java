package com.hh.test.service.impl;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1()
    {
// 1为 int 类型、0代表前面要补位的字符、2代表字符串的长度、d表示参数为整数类型
        String s = String.format("0.%0" + "2" + "d", 1);
        System.out.println(s);
        int a = 20;
        String bb = String.format("%-" + a + "s", 10).replace(" ", "0");
        System.out.println(bb);
        BigDecimal aLong = new BigDecimal(bb);
        System.out.println(aLong.subtract(new BigDecimal(1)));
        // BigDecimal pow = BigDecimal.valueOf(Math.pow(10, 18));
        // int a = 18;
        // for (int i = 0; i < a; i++) {
        //
        // }
        // System.out.println(pow);
    }
}
