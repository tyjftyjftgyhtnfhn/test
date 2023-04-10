// package com.hh.test.service.impl;
//
//
// import com.hh.common.utils.http.HttpUtils;
// import com.hh.test.domain.TestCommon;
// import com.hh.test.service.ITestCommonService;
// import org.junit.jupiter.api.Test;
// import org.slf4j.Logger;
// import org.slf4j.LoggerFactory;
// import org.springframework.boot.test.context.SpringBootTest;
//
// import javax.annotation.Resource;
// import java.util.ArrayList;
// import java.util.List;
// import java.util.stream.Collectors;
//
// @SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
// public class TestCommonServiceImplTest {
//
//     private static final Logger log = LoggerFactory.getLogger(HttpUtils.class);
//
//     @Test
//     public void insert()
//     {
//         long start = System.currentTimeMillis();
//         for (int i = 0; i < 10000; i++) {
//             TestCommon testCommon = new TestCommon();
//             testCommon.setTitle(String.valueOf(i));
//             testCommonService.insert(testCommon);
//         }
//
//         long end = System.currentTimeMillis();
//         log.info("耗时：{}", end - start);
//     }
//
//     @Test
//     public void batchInsert()
//     {
//         long start = System.currentTimeMillis();
//         List<TestCommon> list = new ArrayList<>();
//         for (int i = 0; i < 10000; i++) {
//             TestCommon testCommon = new TestCommon();
//             testCommon.setTitle(String.valueOf(i));
//             list.add(testCommon);
//         }
//         testCommonService.batchInsert(list);
//         long end = System.currentTimeMillis();
//         log.info("耗时：{}", end - start);
//     }
//
//     @Test
//     public void batchUpdate()
//     {
//         long start = System.currentTimeMillis();
//         List<TestCommon> list = testCommonService.selectList(new TestCommon());
//         for (TestCommon testCommon : list) {
//             testCommon.setTitle("你好");
//         }
//         testCommonService.batchUpdate(list);
//         long end = System.currentTimeMillis();
//         log.info("耗时：{}", end - start);
//     }
//
//     @Test
//     public void deleteByIds()
//     {
//         long start = System.currentTimeMillis();
//         List<TestCommon> list = testCommonService.selectList(new TestCommon());
//         List<Long> ids = list.stream().map(TestCommon::getId).collect(Collectors.toList());
//         testCommonService.deleteByIds(ids);
//         long end = System.currentTimeMillis();
//         log.info("耗时：{}", end - start);
//     }
//
//     @Test
//     public void batchDelete()
//     {
//         long start = System.currentTimeMillis();
//         List<TestCommon> list = testCommonService.selectList(new TestCommon());
//         List<Long> ids = list.stream().map(TestCommon::getId).collect(Collectors.toList());
//         testCommonService.batchDelete(ids);
//         long end = System.currentTimeMillis();
//         log.info("耗时：{}", end - start);
//     }
//
//     @Resource
//     private ITestCommonService testCommonService;
// }
