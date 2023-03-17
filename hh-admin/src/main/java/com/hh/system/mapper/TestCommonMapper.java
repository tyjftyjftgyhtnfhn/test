package com.hh.system.mapper;

import java.util.List;
import com.hh.system.domain.TestCommon;

/**
 * 常规演示Mapper接口
 * 
 * @author hh
 * @date 2023-03-17
 */
public interface TestCommonMapper 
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
     * 删除常规演示
     * 
     * @param id 常规演示主键
     * @return 结果
     */
    public int deleteTestCommonById(Long id);

    /**
     * 批量删除常规演示
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTestCommonByIds(Long[] ids);
}
