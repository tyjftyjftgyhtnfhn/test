package com.hh.test.service.impl;

import com.hh.test.domain.TestTree;
import com.hh.test.mapper.TestTreeMapper;
import com.hh.test.service.ITestTreeService;
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.mybatisflex.core.query.QueryChain;
import org.springframework.stereotype.Component;

import java.util.*;

import static com.hh.test.domain.table.TestTreeTableDef.test_tree;

/**
 * 测试树Service业务层处理
 *
 * @author hh
 * @date 2023-10-24
 */
@Component
public class TestTreeServiceImpl extends BaseServiceImpl<TestTreeMapper, TestTree> implements ITestTreeService {


    @Override
    public TestTree selectById(Long id) {
        return getMapper().selectOneById(id);

    }


    @Override
    public List<TestTree> selectList(TestTree testTree) {
        return buildQuery(testTree).list();
    }

    public QueryChain<TestTree> buildQuery(TestTree testTree) {
        return this.queryChain()
                .where(test_tree.parent_id.eq(testTree.getParentId()))
                .and(test_tree.tree_name.like(testTree.getTreeName()))
                .and(test_tree.version.eq(testTree.getVersion()));
    }

    @Override
    public int insert(TestTree testTree) {
        return getMapper().insertSelective(testTree);
    }

    @Override
    public int update(TestTree testTree) {
        return getMapper().update(testTree);
    }

    @Override
    public int deleteByIds(Long[] ids) {
        return getMapper().deleteBatchByIds(Arrays.asList(ids));
    }
}
