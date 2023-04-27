package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;

import javax.annotation.Resource;
import java.util.Map;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestCommonServiceImpl extends BaseServiceImpl<TestCommon, Long> implements ITestCommonService
{
    @Resource
    private TestCommonMapper testCommonMapper;

    @Override
    public TestCommonMapper getBaseMapper() {
        return testCommonMapper;
    }

    @Override
    public ExampleWrapper<TestCommon, Long> buildExample(TestCommon testCommon) {
        Map<String, Object> params = testCommon.getParams();
        ExampleWrapper<TestCommon, Long> wrapper = testCommonMapper.wrapper();
        wrapper.eq(StringUtils.isNotBlank(testCommon.getTitle()), TestCommon::getTitle, testCommon.getTitle());
        wrapper.gt(ObjectUtil.isNotNull(testCommon.getLevel()), TestCommon::getLevel, testCommon.getLevel());
        wrapper.eq(StringUtils.isNotBlank(testCommon.getSendDocNo()), TestCommon::getSendDocNo, testCommon.getSendDocNo());
        wrapper.contains(StringUtils.isNotBlank(testCommon.getSendDocUnit()), TestCommon::getSendDocUnit, testCommon.getSendDocUnit());
        wrapper.eq(ObjectUtil.isNotNull(testCommon.getPublishTime()), TestCommon::getPublishTime, testCommon.getPublishTime());
        wrapper.between(!ObjectUtil.hasNull(params.get("beginDeadline"), params.get("endDeadline")),
                TestCommon::getDeadline ,params.get("beginDeadline"), params.get("endDeadline"));
        wrapper.eq(StringUtils.isNotBlank(testCommon.getLabel()), TestCommon::getLabel, testCommon.getLabel());
        wrapper.gt(ObjectUtil.isNotNull(testCommon.getMoney()), TestCommon::getMoney, testCommon.getMoney());
        wrapper.eq(ObjectUtil.isNotNull(testCommon.getViews()), TestCommon::getViews, testCommon.getViews());
        wrapper.eq(StringUtils.isNotBlank(testCommon.getNewfileId()), TestCommon::getNewfileId, testCommon.getNewfileId());
        wrapper.eq(StringUtils.isNotBlank(testCommon.getImageId()), TestCommon::getImageId, testCommon.getImageId());
        return wrapper;
    }
}
