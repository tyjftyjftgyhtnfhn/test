package com.hh.system.service.impl;

import com.hh.common.utils.uuid.IdUtils;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1()
    {
        Long aLong = IdUtils.snowflakeId();
        System.out.println(aLong);

        String aLonga = IdUtils.snowflakeIdStr();
        System.out.println(aLonga);
    }
}
