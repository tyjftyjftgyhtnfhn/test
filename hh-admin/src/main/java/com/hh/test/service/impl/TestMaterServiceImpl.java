package com.hh.test.service.impl;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.ObjectUtil;
import com.hh.test.domain.TestMater;
import com.hh.test.domain.TestSub;
import com.hh.test.mapper.TestMaterMapper;
import com.hh.test.service.ITestMaterService;
import com.hh.test.service.ITestSubService;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.page.TableDataInfo;
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.hh.mybatisflex.utils.PageUtils;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryChain;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.Resource;

import java.util.*;
import java.util.Map;

import static com.hh.test.domain.table.TestMaterTableDef.test_mater;
import static com.hh.test.domain.table.TestSubTableDef.test_sub;

/**
 * 主子演示Service业务层处理
 *
 * @author hh
 * @date 2023-10-24
 */
@Component
public class TestMaterServiceImpl extends BaseServiceImpl<TestMaterMapper, TestMater> implements ITestMaterService {

    @Resource
    private ITestSubService testSubService;


    @Override
    public TestMater selectById(Long id) {
        TestMater testMater = getMapper().selectOneById(id);
        List<TestSub> subDoList = testSubService.list(test_sub.legal_id.eq(testMater.getId()));
        testMater.setTestSubList(subDoList);
        return testMater;

    }

    @Override
    public TableDataInfo<TestMater> selectPage(PageDomain pageDomain, TestMater testMater) {
        Page<TestMater> page = buildQuery(testMater).page(new Page<>(pageDomain.getPageNum(), pageDomain.getPageSize()));
        if (CollUtil.isEmpty(page.getRecords())) {
            page.setRecords(Collections.emptyList());
        }
        return PageUtils.build(page);
    }

    @Override
    public List<TestMater> selectList(TestMater testMater) {
        return buildQuery(testMater).list();
    }

    public QueryChain<TestMater> buildQuery(TestMater testMater) {
        Map<String, Object> params = testMater.getParams();
        return this.queryChain()
                .where(test_mater.law_firm_name.like(testMater.getLawFirmName()))
                .and(test_mater.address.eq(testMater.getAddress()))
                .and(test_mater.file_id.eq(testMater.getFileId()))
                .and(test_mater.state.eq(testMater.getState()))
                .and(test_mater.publish_time.between(params.get("beginPublishTime"), params.get("endPublishTime"))
                        .when(!ObjectUtil.hasNull(params.get("beginPublishTime"), params.get("endPublishTime"))));
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int insert(TestMater testMater) {
        int rows = getMapper().insertSelective(testMater);
        insertTestSub(testMater);
        return rows;
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int update(TestMater testMater) {
        testSubService.remove(test_sub.legal_id.eq(testMater.getId()));
        insertTestSub(testMater);
        return getMapper().update(testMater);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int deleteByIds(Long[] ids) {
        List<Long> idList = Arrays.asList(ids);
        testSubService.remove(test_sub.legal_id.in(idList));
        return getMapper().deleteBatchByIds(idList);
    }

    private void insertTestSub(TestMater testMater) {
        List<TestSub> subList = testMater.getTestSubList();
        Long id = testMater.getId();
        if (CollUtil.isNotEmpty(subList)) {
            subList.forEach(sub -> sub.setLegalId(id));
            testSubService.saveBatch(subList);
        }
    }
}
