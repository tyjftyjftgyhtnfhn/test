package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestCommon;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.service.ITestCommonService;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Map;

import static com.hh.test.domain.tables.TestCommonTableDef.test_common;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-05-02
 */
@Service
public class TestCommonServiceImpl extends BaseServiceImpl<TestCommon> implements ITestCommonService
{
    @Resource
    private TestCommonMapper testCommonMapper;

    @Override
    public TestCommonMapper getBaseMapper() {
        return testCommonMapper;
    }

    @Override
    public QueryWrapper buildWrapper(TestCommon testCommon) {
        Map<String, Object> params = testCommon.getParams();
        QueryWrapper query = QueryWrapper.create()
                .and(test_common.title.eq(testCommon.getTitle()))
                .and(test_common.level.gt(testCommon.getLevel()))
                .and(test_common.send_doc_no.eq(testCommon.getSendDocNo()))
                .and(test_common.send_doc_unit.like(testCommon.getSendDocUnit()))
                .and(test_common.publish_time.eq(testCommon.getPublishTime()))
                .and(test_common.deadline.between(params.get("beginDeadline"), params.get("endDeadline"))
                        .when(!ObjectUtil.hasNull(params.get("beginDeadline"), params.get("endDeadline"))))
                .and(test_common.label.eq(testCommon.getLabel()))
                .and(test_common.money.gt(testCommon.getMoney()))
                .and(test_common.views.eq(testCommon.getViews()))
                .and(test_common.newfileId.eq(testCommon.getNewfileId()))
                .and(test_common.imageId.eq(testCommon.getImageId()));
        return query;
    }

}
