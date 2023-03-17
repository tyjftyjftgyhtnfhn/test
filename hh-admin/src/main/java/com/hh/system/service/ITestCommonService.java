package com.hh.system.service;

import java.util.List;
import com.hh.system.domain.TestCommon;

/**
 * 常规演示Service接口
 * 
 * @author hh
 * @date 2023-03-17
 */
public interface ITestCommonService 
{
    /**
     * 查询常规演示
     * 
     * @param id 常规演示主键
     * @return 常规演示
     */
    public TestCommon selectTestCommonById(Long id);

    /**
     * 查询常规演示列表
     * 
     * @param testCommon 常规演示
     * @return 常规演示集合
     */
    public List<TestCommon> selectTestCommonList(TestCommon testCommon);

    /**
     * 新增常规演示
     * 
     * @param testCommon 常规演示
     * @return 结果
     */
    public int insertTestCommon(TestCommon testCommon);

    /**
     * 修改常规演示
     * 
     * @param testCommon 常规演示
     * @return 结果
     */
    public int updateTestCommon(TestCommon testCommon);

    /**
     * 批量删除常规演示
     * 
     * @param ids 需要删除的常规演示主键集合
     * @return 结果
     */
    public int deleteTestCommonByIds(Long[] ids);

    /**
     * 删除常规演示信息
     * 
     * @param id 常规演示主键
     * @return 结果
     */
    public int deleteTestCommonById(Long id);
}
