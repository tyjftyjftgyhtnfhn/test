package com.hh.system.service.impl;

import java.util.List;
import com.hh.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.hh.system.mapper.TestCommonMapper;
import com.hh.system.domain.TestCommon;
import com.hh.system.service.ITestCommonService;

/**
 * 常规演示Service业务层处理
 * 
 * @author hh
 * @date 2023-03-17
 */
@Service
public class TestCommonServiceImpl implements ITestCommonService 
{
    @Autowired
    private TestCommonMapper testCommonMapper;

    /**
     * 查询常规演示
     * 
     * @param id 常规演示主键
     * @return 常规演示
     */
    @Override
    public TestCommon selectTestCommonById(Long id)
    {
        return testCommonMapper.selectTestCommonById(id);
    }

    /**
     * 查询常规演示列表
     * 
     * @param testCommon 常规演示
     * @return 常规演示
     */
    @Override
    public List<TestCommon> selectTestCommonList(TestCommon testCommon)
    {
        return testCommonMapper.selectTestCommonList(testCommon);
    }

    /**
     * 新增常规演示
     * 
     * @param testCommon 常规演示
     * @return 结果
     */
    @Override
    public int insertTestCommon(TestCommon testCommon)
    {
        testCommon.setCreateTime(DateUtils.getNowDate());
        return testCommonMapper.insertTestCommon(testCommon);
    }

    /**
     * 修改常规演示
     * 
     * @param testCommon 常规演示
     * @return 结果
     */
    @Override
    public int updateTestCommon(TestCommon testCommon)
    {
        testCommon.setUpdateTime(DateUtils.getNowDate());
        return testCommonMapper.updateTestCommon(testCommon);
    }

    /**
     * 批量删除常规演示
     * 
     * @param ids 需要删除的常规演示主键
     * @return 结果
     */
    @Override
    public int deleteTestCommonByIds(Long[] ids)
    {
        return testCommonMapper.deleteTestCommonByIds(ids);
    }

    /**
     * 删除常规演示信息
     * 
     * @param id 常规演示主键
     * @return 结果
     */
    @Override
    public int deleteTestCommonById(Long id)
    {
        return testCommonMapper.deleteTestCommonById(id);
    }
}
