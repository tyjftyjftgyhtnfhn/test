package com.hh.system.mapper;

import com.hh.common.core.mapper.BaseMapper;
import com.hh.system.domain.TestCommon;

import java.util.List;

/**
 * 常规演示Mapper接口
 *
 * @author hh
 * @date 2023-03-17
 */
public interface TestCommonMapper extends BaseMapper<TestCommon>
{

    void updateBatchById(List<TestCommon> testCommon);
}
