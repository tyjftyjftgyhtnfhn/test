package com.hh.test.service.impl;

import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestSubMapper;
import com.hh.test.domain.TestSub;
import com.hh.test.service.ITestSubService;

import javax.annotation.Resource;

/**
 * 子Service业务层处理
 *
 * @author hh
 * @date 2023-05-03
 */
@Service
public class TestSubServiceImpl extends BaseServiceImpl<TestSub> implements ITestSubService
{
    @Resource
    private TestSubMapper testSubMapper;

    @Override
    public TestSubMapper getMapper() {
        return testSubMapper;
    }

}
