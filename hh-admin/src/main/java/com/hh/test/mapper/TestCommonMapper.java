package com.hh.test.mapper;

import com.hh.mybatis.mapper.BaseMapper;
import com.hh.test.domain.TestCommon;
import io.mybatis.mapper.base.EntityProvider;
import io.mybatis.provider.Caching;
import org.apache.ibatis.annotations.InsertProvider;
import org.apache.ibatis.annotations.Lang;
import org.apache.poi.ss.formula.functions.T;

/**
 * 常规演示Mapper接口
 *
 * @author hh
 * @date 2023-04-07
 */
public interface TestCommonMapper extends BaseMapper<TestCommon>
{

}
