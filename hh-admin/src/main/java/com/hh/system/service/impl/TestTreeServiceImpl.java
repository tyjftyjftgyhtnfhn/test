package com.hh.system.service.impl;

import com.hh.common.core.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;
import com.hh.system.mapper.TestTreeMapper;
import com.hh.system.domain.TestTree;
import com.hh.system.service.ITestTreeService;

import javax.annotation.Resource;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-03-23
 */
@Service
public class TestTreeServiceImpl extends BaseServiceImpl<TestTree> implements ITestTreeService
{
    @Resource
    private TestTreeMapper testTreeMapper;

    @Override
    public TestTreeMapper getBaseMapper() {
        return testTreeMapper;
    }
}
