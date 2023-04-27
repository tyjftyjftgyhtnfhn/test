package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestTreeMapper;
import com.hh.test.domain.TestTree;
import com.hh.test.service.ITestTreeService;

import javax.annotation.Resource;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-04-27
 */
@Service
public class TestTreeServiceImpl extends BaseServiceImpl<TestTree, Long> implements ITestTreeService
{
    @Resource
    private TestTreeMapper testTreeMapper;

    @Override
    public TestTreeMapper getBaseMapper() {
        return testTreeMapper;
    }

    @Override
    public ExampleWrapper<TestTree, Long> buildExample(TestTree testTree) {
        ExampleWrapper<TestTree, Long> wrapper = testTreeMapper.wrapper();
        wrapper.eq(ObjectUtil.isNotNull(testTree.getParentId()), TestTree::getParentId, testTree.getParentId());
        wrapper.contains(StringUtils.isNotBlank(testTree.getTreeName()), TestTree::getTreeName, testTree.getTreeName());
        wrapper.eq(ObjectUtil.isNotNull(testTree.getVersion()), TestTree::getVersion, testTree.getVersion());
        return wrapper;
    }

}
