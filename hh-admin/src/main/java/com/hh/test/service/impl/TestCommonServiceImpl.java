package com.hh.test.service.impl;

import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;


import static com.hh.test.domain.tables.TestCommonTableDef.test_common;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-05-17
 */
@Service
public class TestCommonServiceImpl extends BaseServiceImpl<TestCommonMapper, TestCommon> implements ITestCommonService
{

    @Override
    public QueryWrapper buildWrapper(TestCommon testCommon) {
        QueryWrapper query = QueryWrapper.create()
                .where(test_common.title.eq(testCommon.getTitle()))
                .and(test_common.level.eq(testCommon.getLevel()))
                .and(test_common.send_doc_no.eq(testCommon.getSendDocNo()))
                .and(test_common.send_doc_unit.eq(testCommon.getSendDocUnit()))
                .and(test_common.publish_time.eq(testCommon.getPublishTime()))
                .and(test_common.deadline.eq(testCommon.getDeadline()))
                .and(test_common.label.eq(testCommon.getLabel()))
                .and(test_common.content.eq(testCommon.getContent()))
                .and(test_common.money.eq(testCommon.getMoney()))
                .and(test_common.views.eq(testCommon.getViews()))
                .and(test_common.newfileId.eq(testCommon.getNewfileId()))
                .and(test_common.imageId.eq(testCommon.getImageId()));
        return query;
    }

}
