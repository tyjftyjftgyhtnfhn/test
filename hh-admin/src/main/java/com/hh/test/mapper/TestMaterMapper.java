package com.hh.test.mapper;

import com.hh.test.domain.TestMater;
import com.mybatisflex.core.BaseMapper;

import java.io.Serializable;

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
    default TestMater selectById(Serializable id)
    {
        return selectOneById(id);
    }
}
