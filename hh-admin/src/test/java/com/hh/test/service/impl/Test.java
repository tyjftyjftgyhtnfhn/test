package com.hh.test.service.impl;

import com.hh.test.domain.TestCommon;
import com.mybatisflex.core.exception.FlexExceptions;
import org.apache.ibatis.reflection.Reflector;
import org.apache.ibatis.reflection.invoker.Invoker;

import java.lang.reflect.InvocationTargetException;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1() throws InvocationTargetException, IllegalAccessException {
        Object entity = new TestCommon();
        try {
            Invoker setInvoker = new Reflector(TestCommon.class).getSetInvoker("id");
            setInvoker.invoke(entity, new Object[]{2524311159001162L});
            System.out.println(123);
        } catch (Exception e) {
            throw FlexExceptions.wrap(e);
        }
    }
}
