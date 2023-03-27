package com.hh.test.service.impl;

import com.hh.common.core.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;

import javax.annotation.Resource;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-03-25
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
}
