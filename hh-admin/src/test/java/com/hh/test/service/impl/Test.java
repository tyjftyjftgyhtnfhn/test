package com.hh.test.service.impl;

import com.alibaba.fastjson2.JSON;
import com.hh.common.core.domain.AjaxResult;

public class Test {

    @org.junit.jupiter.api.Test
    public void test1()
    {
        // Long aLong = IdUtils.snowflakeId();
        // System.out.println(aLong);
        //
        // String aLonga = IdUtils.snowflakeIdStr();
        // System.out.println(aLonga);


        // List<SysDictData> sysDictDatas = new ArrayList<>();
        // SysDictData sysDictData = new SysDictData();
        // sysDictData.setDictLabel("11");
        // sysDictDatas.add(sysDictData);
        //
        // List<SysDictDataDto> sysDictDataDtos = BeanUtil.copyToList(sysDictDatas, SysDictDataDto.class);
        // System.out.println(sysDictDataDtos);

        String msg = JSON.toJSONString(AjaxResult.error(201, "msg"));
        System.out.println(msg);
    }
}
