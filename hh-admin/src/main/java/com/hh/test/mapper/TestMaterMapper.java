package com.hh.test.mapper;

import com.hh.mybatis.mapper.BaseMapper;
import com.hh.test.domain.TestMater;
import com.hh.test.domain.TestSub;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * 主子演示Mapper接口
 *
 * @author hh
 * @date 2023-04-13
 */
public interface TestMaterMapper extends BaseMapper<TestMater>
{

    /**
     * 根据id查询
     *
     * @param id 主键
     * @return 实体
     */
    TestMater selectById(Serializable id);

    /**
     * 批量删除子
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    int deleteTestSubByLegalIds(Collection<?> ids);

    /**
     * 批量新增子
     *
     * @param testSubList 子列表
     * @return 结果
     */
    int batchTestSub(List<TestSub> testSubList);


    /**
     * 通过主子演示主键删除子信息
     *
     * @param id 主子演示ID
     * @return 结果
     */
     int deleteTestSubByLegalId(Serializable id);
}
