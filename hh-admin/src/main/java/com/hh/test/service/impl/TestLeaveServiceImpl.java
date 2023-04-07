package com.hh.test.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestLeaveMapper;
import com.hh.test.domain.TestLeave;
import com.hh.test.service.ITestLeaveService;

import javax.annotation.Resource;

/**
 * OA 请假申请Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestLeaveServiceImpl extends BaseServiceImpl<TestLeave> implements ITestLeaveService
{
    @Resource
    private TestLeaveMapper testLeaveMapper;

    @Override
    public TestLeaveMapper getBaseMapper() {
        return testLeaveMapper;
    }
}
