package com.hh.system.service.impl;


import com.hh.common.utils.DateUtils;
import com.hh.common.utils.SecurityUtils;
import com.hh.system.domain.TestCommon;
import com.hh.system.mapper.TestCommonMapper;
import com.hh.system.service.ITestCommonService;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@Slf4j
public class TestCommonServiceImplTest {

    @Test
    public void insert()
    {
        long start = System.currentTimeMillis();
        for (int i = 0; i < 10000; i++) {
            TestCommon testCommon = new TestCommon();
            testCommon.setTitle(String.valueOf(i));
            testCommonService.insert(testCommon);
        }

        long end = System.currentTimeMillis();
        log.info("耗时：{}", end - start);
    }

    @Test
    public void batchInsert()
    {
        long start = System.currentTimeMillis();
        List<TestCommon> list = new ArrayList<>();
        for (int i = 0; i < 10000; i++) {
            TestCommon testCommon = new TestCommon();
            testCommon.setTitle(String.valueOf(i));
            list.add(testCommon);
        }
        testCommonService.batchInsert(list);
        long end = System.currentTimeMillis();
        log.info("耗时：{}", end - start);
    }

    @Test
    public void batchUpdate()
    {
        long start = System.currentTimeMillis();
        List<TestCommon> list = testCommonService.selectList(new TestCommon());
        for (TestCommon testCommon : list) {
            testCommon.setTitle("你好");
        }
        testCommonService.batchUpdate(list);
        long end = System.currentTimeMillis();
        log.info("耗时：{}", end - start);
    }

    @Test
    public void batchDelete()
    {
        long start = System.currentTimeMillis();
        List<TestCommon> list = testCommonService.selectList(new TestCommon());
        List<Long> ids = list.stream().map(TestCommon::getId).collect(Collectors.toList());
        testCommonService.deleteByIds(ids);
        long end = System.currentTimeMillis();
        log.info("耗时：{}", end - start);
    }

    @Resource
    private ITestCommonService testCommonService;

    @Resource
    private TestCommonMapper testCommonMapper;


    /**
     * 批量插入
     * @return
     */
    @Test
    public void batchInsertEntity(){
        long start = System.currentTimeMillis();
        List<TestCommon> list = testCommonService.selectList(new TestCommon());
        int batch = 0;
        List<TestCommon> list1 = new ArrayList<>();
        for (TestCommon record : list) {
            record.setTitle("测试");
            record.setCreateBy(SecurityUtils.getUsernameNe());
            record.setCreateTime(DateUtils.getNowDate());
            list1.add(record);
            batch++;
            if (batch == 1000) {
                testCommonMapper.updateBatchById(list1);
                list1 = new ArrayList<>();
                batch = 0;
            }
        }
        long end = System.currentTimeMillis();
        log.info("耗时：{}", end - start);
    }


}
