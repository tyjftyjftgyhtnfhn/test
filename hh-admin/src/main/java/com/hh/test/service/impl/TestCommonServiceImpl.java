package com.hh.test.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.Example;
import org.apache.poi.ss.formula.functions.T;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;

import javax.annotation.Resource;
import java.util.List;
import java.util.Map;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestCommonServiceImpl extends BaseServiceImpl<TestCommon> implements ITestCommonService
{
    @Resource
    private TestCommonMapper testCommonMapper;

    @Override
    public TestCommonMapper getBaseMapper() {
        return testCommonMapper;
    }

    /**
     * 查询列表
     *
     * @param entity 实体列表
     * @return 集合
     */
    @Override
    public List<TestCommon> selectList(TestCommon entity) {
        Example<TestCommon> example = buildExample(entity);
        return getBaseMapper().selectList1(example);
    }

    public Example<TestCommon> buildExample(TestCommon testCommon) {
        Example<TestCommon> example = new Example();
        example.createCriteria().andEqualTo(TestCommon::getTitle, testCommon.getTitle());
        example.createCriteria().andBetween(TestCommon::getDeadline, testCommon.getParams().get("beginDeadline")
            ,testCommon.getParams().get("beginDeadline"));
        return example;
    }
}
