package com.hh.mybatis;

import com.hh.common.utils.uuid.IdUtils;
import com.hh.mybatis.domain.TestCommon;
import com.hh.mybatis.mapper.TestCommonMapper;
import io.mybatis.mapper.example.Example;
import org.apache.ibatis.session.SqlSession;
import org.junit.AfterClass;
import org.junit.Test;

import java.util.Arrays;
import java.util.List;

public class TestCommonMapperTest extends BaseMapperTest {
    @Test
    public void insert() {
        SqlSession sqlSession = getSqlSession();
        TestCommonMapper testCommonMapper = sqlSession.getMapper(TestCommonMapper.class);
        TestCommon testCommon = new TestCommon();
        testCommon.setId(IdUtils.snowflakeId());
        testCommon.setTitle("测试2");
        testCommonMapper.insert(testCommon);
        sqlSession.commit();
    }

    @Test
    public void testSelectById() {
        SqlSession sqlSession = getSqlSession();
        TestCommonMapper testCommonMapper = sqlSession.getMapper(TestCommonMapper.class);
        TestCommon testCommon = testCommonMapper.selectById(1651126810391482368L);
        System.out.println(testCommon);
    }

    @Test
    public void testUpdateById() {
        SqlSession sqlSession = getSqlSession();
        TestCommonMapper testCommonMapper = sqlSession.getMapper(TestCommonMapper.class);
        TestCommon testCommon = testCommonMapper.selectById(1651158373208559616l);
        testCommon.setTitle("");
        testCommonMapper.updateById(testCommon);
        testCommon = testCommonMapper.selectById(1651158373208559616l);
        System.out.println(testCommon);
    }

    @Test
    public void testDeleteById() {
        SqlSession sqlSession = getSqlSession();
        TestCommonMapper testCommonMapper = sqlSession.getMapper(TestCommonMapper.class);
        System.out.println(testCommonMapper.deleteById(1651126810391482368L));
        sqlSession.commit();
    }

    @Test
    public void testDeleteByIds() {
        SqlSession sqlSession = getSqlSession();
        TestCommonMapper testCommonMapper = sqlSession.getMapper(TestCommonMapper.class);
        List<Long> longs = Arrays.asList(1651158349485576192L, 1651158373208559616L);
        System.out.println(testCommonMapper.deleteByIds(longs));
        sqlSession.commit();
    }
}
