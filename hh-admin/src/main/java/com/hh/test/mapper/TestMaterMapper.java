package com.hh.test.mapper;

import com.hh.mybatis.mapper.BaseMapper;
import com.hh.test.domain.TestMater;
import com.hh.test.domain.TestSub;
import org.apache.poi.ss.formula.functions.T;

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
    * // TODO min mapper 主子表生成方式确定
    * @param id 主键
    * @return 实体
    */
    @Override
    TestMater selectById(Serializable id);
    /**
     * 批量删除子
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTestSubByLegalIds(Collection<? extends Serializable> ids);

    /**
     * 批量新增子
     *
     * @param testSubList 子列表
     * @return 结果
     */
    public int batchTestSub(List<TestSub> testSubList);


    /**
     * 通过主子演示主键删除子信息
     *
     * @param id 主子演示ID
     * @return 结果
     */
    public int deleteTestSubByLegalId(Serializable id);
}
