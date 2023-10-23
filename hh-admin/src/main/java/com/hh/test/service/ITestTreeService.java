package com.hh.test.service;

import com.hh.test.domain.TestTree;
import com.hh.mybatisflex.service.IBaseService;

import java.util.List;

/**
 * 测试树Service接口
 *
 * @author hh
 */
public interface ITestTreeService extends IBaseService<TestTree> {
    /**
     * 查询测试树
     *
     * @param id 测试树主键
     * @return 测试树
     */
    public TestTree selectById(Long id);


    /**
     * 查询测试树列表
     *
     * @param testTree 测试树
     * @return 测试树集合
     */
    public List<TestTree> selectList(TestTree testTree);

    /**
     * 新增测试树
     *
     * @param testTree 测试树
     * @return 结果
     */
    public int insert(TestTree testTree);

    /**
     * 修改测试树
     *
     * @param testTree 测试树
     * @return 结果
     */
    public int update(TestTree testTree);

    /**
     * 批量删除测试树
     *
     * @param ids 需要删除的测试树主键集合
     * @return 结果
     */
    public int deleteByIds(Long[] ids);

}
