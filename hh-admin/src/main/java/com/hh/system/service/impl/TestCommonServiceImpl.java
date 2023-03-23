package com.hh.system.service.impl;

import com.hh.common.core.service.impl.BaseServiceImpl;
import com.hh.system.domain.TestCommon;
import com.hh.system.mapper.TestCommonMapper;
import com.hh.system.service.ITestCommonService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-03-17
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
