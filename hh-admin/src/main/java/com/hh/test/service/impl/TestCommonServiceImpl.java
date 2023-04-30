package com.hh.test.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestCommon;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.service.ITestCommonService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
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
