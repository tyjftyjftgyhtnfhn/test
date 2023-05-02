package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.DateUtils;
import com.hh.common.utils.StringUtils;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.test.domain.TestMater;
import com.hh.test.domain.TestSub;
import com.hh.test.mapper.TestMaterMapper;
import com.hh.test.service.ITestMaterService;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.Serializable;
import java.util.*;

import static com.hh.test.domain.tables.TestMaterTableDef.test_mater;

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

    @Override
    public TestMaterMapper getBaseMapper() {
        return testMaterMapper;
    }

    @Override
    public QueryWrapper buildWrapper(TestMater testMater) {
        Map<String, Object> params = testMater.getParams();
        QueryWrapper query = QueryWrapper.create();
        query.and(test_mater.law_firm_name.like(testMater.getLawFirmName()).when(StringUtils.isNotBlank(testMater.getLawFirmName())));
        query.and(test_mater.address.eq(testMater.getAddress()).when(StringUtils.isNotBlank(testMater.getAddress())));
        query.and(test_mater.file_id.eq(testMater.getFileId()).when(StringUtils.isNotBlank(testMater.getFileId())));
        query.and(test_mater.state.eq(testMater.getState()));
        query.and(test_mater.publish_time.between(params.get("beginPublishTime"), params.get("endPublishTime"))
                .when(!ObjectUtil.hasNull(params.get("beginPublishTime"), params.get("endPublishTime"))));
        return query;
    }

    /**
     * 新增主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int insert(TestMater testMater)
    {
        int rows = super.insert(testMater);
        insertTestSub(testMater);
        return rows;
    }

    /**
     * 修改主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int updateById(TestMater testMater)
    {
        testMaterMapper.deleteTestSubByLegalId(testMater.getId());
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
    public int deleteByIds(Collection<? extends Serializable> ids)
    {
        testMaterMapper.deleteTestSubByLegalIds(ids);
        return super.deleteByIds(ids);
    }

    /**
     * 删除主子演示信息
     *
     * @param id 主子演示主键
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int deleteById(Serializable id)
    {
        testMaterMapper.deleteTestSubByLegalId(id);
        return super.deleteById(id);
    }

    /**
     * 新增子信息
     *
     * @param testMater 主子演示对象
     */
    private void insertTestSub(TestMater testMater)
    {
        List<TestSub> testSubList = testMater.getTestSubList();
        Long id = testMater.getId();
        if (StringUtils.isNotNull(testSubList))
        {
            List<TestSub> list = new ArrayList<>();
            for (TestSub testSub : testSubList)
            {
                Date date = ObjectUtil.isNotNull(testSub.getCreateTime())
                        ? testSub.getCreateTime() : DateUtils.getNowDate();
                String username = StringUtils.isNotBlank(testSub.getCreateBy())
                        ? testSub.getCreateBy() : SecurityUtils.getUsernameNe();

                testSub.setLegalId(id);
                testSub.setCreateTime(date);
                testSub.setUpdateTime(date);
                testSub.setCreateBy(username);
                testSub.setUpdateBy(username);
                testSub.setDelFlag("0");
                list.add(testSub);
            }
            if (list.size() > 0)
            {
                testMaterMapper.batchTestSub(list);
            }
        }
    }
}
