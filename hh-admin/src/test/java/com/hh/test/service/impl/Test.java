package com.hh.test.service.impl;

import java.lang.reflect.InvocationTargetException;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1() throws InvocationTargetException, IllegalAccessException {
        int counter = 0;
        System.out.println(counter++);
    }
}
