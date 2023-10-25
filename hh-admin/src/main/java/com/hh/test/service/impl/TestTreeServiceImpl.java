package com.hh.test.service.impl;

import cn.hutool.core.collection.CollUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hh.test.domain.TestTree;
import com.hh.test.mapper.TestTreeMapper;
import com.hh.test.service.ITestTreeService;
import com.hh.common.utils.StringUtils;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Component;
import javax.annotation.Resource;

import java.util.*;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-10-25
 */
@Component
public class TestTreeServiceImpl extends BaseServiceImpl<TestTreeMapper, TestTree> implements ITestTreeService {

    @Resource
    private TestTreeMapper testTreeMapper;



    @Override
    public TestTree selectById(Long id) {
        return testTreeMapper.selectById(id);

    }


    @Override
    public List<TestTree> selectList(TestTree testTree) {
        List<TestTree> testTrees = testTreeMapper.selectList(buildQuery(testTree));
        if (CollUtil.isEmpty(testTrees)) {
            return Collections.emptyList();
        }
        return testTrees;
    }

    public LambdaQueryWrapper<TestTree> buildQuery(TestTree testTree) {
        return Wrappers.lambdaQuery(TestTree.class)
                .eq(testTree.getParentId() != null, TestTree::getParentId, testTree.getParentId())
                .like(StringUtils.isNotBlank(testTree.getTreeName()), TestTree::getTreeName, testTree.getTreeName())
                .eq(testTree.getVersion() != null, TestTree::getVersion, testTree.getVersion())
                .orderByDesc(TestTree::getCreateTime);
    }

    @Override
    public boolean insert(TestTree testTree) {
        return testTreeMapper.insert(testTree) > 0;
    }

    @Override
    public boolean update(TestTree testTree) {
        return testTreeMapper.updateById(testTree) > 0;
    }

    @Override
    public boolean deleteByIds(Long[] ids) {
        return testTreeMapper.deleteBatchIds(Arrays.asList(ids)) > 0;
    }


}
