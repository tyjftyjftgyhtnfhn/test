package com.hh.test.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestTree;
import com.hh.test.mapper.TestTreeMapper;
import com.hh.test.service.ITestTreeService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-04-27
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
