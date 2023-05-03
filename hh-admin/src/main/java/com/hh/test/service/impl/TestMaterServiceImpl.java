package com.hh.test.service.impl;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.ObjectUtil;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestMater;
import com.hh.test.domain.TestSub;
import com.hh.test.mapper.TestMaterMapper;
import com.hh.test.service.ITestMaterService;
import com.hh.test.service.ITestSubService;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.Serializable;
import java.util.Collection;
import java.util.List;
import java.util.Map;

import static com.hh.test.domain.tables.TestMaterTableDef.test_mater;
import static com.hh.test.domain.tables.TestSubTableDef.test_sub;

/**
 * 主子演示Service业务层处理
 *
 * @author hh
 * @date 2023-04-13
 */
@Service
public class TestMaterServiceImpl extends BaseServiceImpl<TestMater> implements ITestMaterService
{
    @Resource
    private TestMaterMapper testMaterMapper;

    @Resource
    private ITestSubService testSubService;

    @Override
    public TestMaterMapper getBaseMapper() {
        return testMaterMapper;
    }

    @Override
    public QueryWrapper buildWrapper(TestMater testMater) {
        Map<String, Object> params = testMater.getParams();
        QueryWrapper query = QueryWrapper.create()
                .and(test_mater.law_firm_name.like(testMater.getLawFirmName()))
                .and(test_mater.address.eq(testMater.getAddress()))
                .and(test_mater.file_id.eq(testMater.getFileId()))
                .and(test_mater.state.eq(testMater.getState()))
                .and(test_mater.publish_time.between(params.get("beginPublishTime"), params.get("endPublishTime"))
                        .when(!ObjectUtil.hasNull(params.get("beginPublishTime"), params.get("endPublishTime"))));
        return query;
    }

    /**
     * 根据id查询
     *
     * @param id 主键
     * @return 实体
     */
    @Override
    public TestMater getById(Serializable id) {
        TestMater testMater = super.getById(id);
        List<TestSub> testSubList = testSubService.list(test_sub.legal_id.eq(testMater.getId()));
        testMater.setTestSubList(testSubList);
        return testMater;
    }

    /**
     * 新增主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean insertSelective(TestMater testMater)
    {
        boolean flag = super.insertSelective(testMater);
        insertTestSub(testMater);
        return flag;
    }

    /**
     * 修改主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean updateById(TestMater testMater)
    {
        testSubService.remove(test_sub.legal_id.eq(testMater.getId()));
        insertTestSub(testMater);
        return super.updateById(testMater);
    }

    /**
     * 批量删除主子演示
     *
     * @param ids 需要删除的主子演示主键
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean removeByIds(Collection<? extends Serializable> ids)
    {
        testSubService.remove(test_sub.legal_id.in(ids));
        return super.removeByIds(ids);
    }

    /**
     * 删除主子演示信息
     *
     * @param id 主子演示主键
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean removeById(Serializable id)
    {
        testSubService.remove(test_sub.legal_id.eq(id));
        return super.removeById(id);
    }

    /**
     * 新增子信息
     *
     * @param testMater 主子演示对象
     */
    private void insertTestSub(TestMater testMater)
    {
        // TODO min 软删除问题，id重复
        List<TestSub> testSubList = testMater.getTestSubList();
        Long id = testMater.getId();
        if (CollUtil.isNotEmpty(testSubList))
        {
            for (TestSub testSub : testSubList)
            {
                testSub.setLegalId(id);
            }
            if (CollUtil.isNotEmpty(testSubList))
            {
                testSubService.batchInsert(testSubList);
            }
        }
    }
}
