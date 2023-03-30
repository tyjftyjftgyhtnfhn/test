package com.hh.test.service.impl;

import java.util.HashMap;
import java.util.Map;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1()
    {
        Map<Long, String> recordMap = new HashMap<>();
        recordMap.put(1L, "as");
        recordMap.put(2L, "bbb");
        System.out.println(recordMap.get(1L));
        System.out.println(recordMap.get(2L));
    }
}
