package com.hh.test.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.test.domain.TestSub;
import com.hh.test.mapper.TestMaterMapper;
import com.hh.test.domain.TestMater;
import com.hh.test.service.ITestMaterService;

import javax.annotation.Resource;

/**
 * 主子演示Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestMaterServiceImpl extends BaseServiceImpl<TestMater> implements ITestMaterService
{
    @Resource
    private TestMaterMapper testMaterMapper;

    @Override
    public TestMaterMapper getBaseMapper() {
        return testMaterMapper;
    }
}
