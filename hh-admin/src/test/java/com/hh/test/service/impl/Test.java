package com.hh.test.service.impl;

import com.hh.test.domain.TestCommon;
import com.mybatisflex.core.exception.FlexExceptions;
import org.apache.ibatis.reflection.Reflector;
import org.apache.ibatis.reflection.invoker.Invoker;

import java.lang.reflect.InvocationTargetException;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1() throws InvocationTargetException, IllegalAccessException {
        int counter=0;
        System.out.println(counter++);
    }
}
