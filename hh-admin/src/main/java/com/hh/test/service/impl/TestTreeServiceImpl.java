package com.hh.test.service.impl;

import com.hh.common.utils.StringUtils;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestTree;
import com.hh.test.mapper.TestTreeMapper;
import com.hh.test.service.ITestTreeService;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

import static com.hh.test.domain.tables.TestTreeTableDef.test_tree;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-05-02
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

    @Override
    public QueryWrapper buildWrapper(TestTree testTree) {
        QueryWrapper query = QueryWrapper.create();
        query.and(test_tree.parent_id.eq(testTree.getParentId()));
        query.and(test_tree.tree_name.like(testTree.getTreeName()).when(StringUtils.isNotBlank(testTree.getTreeName())));
        query.and(test_tree.version.eq(testTree.getVersion()));
        return query;
    }

}
