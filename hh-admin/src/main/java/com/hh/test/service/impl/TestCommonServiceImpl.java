package com.hh.test.service.impl;

import cn.hutool.core.collection.CollUtil;
import com.hh.test.domain.TestCommon;
import com.hh.test.mapper.TestCommonMapper;
import com.hh.test.service.ITestCommonService;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.page.TableDataInfo;
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.hh.mybatisflex.utils.PageUtils;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryChain;
import org.springframework.stereotype.Component;

import java.util.*;

import static com.hh.test.domain.table.TestCommonTableDef.test_common;

/**
 * 常规演示Service业务层处理
 *
 * @author hh
 * @date 2023-10-24
 */
@Component
public class TestCommonServiceImpl extends BaseServiceImpl<TestCommonMapper, TestCommon> implements ITestCommonService {


    @Override
    public TestCommon selectById(Long id) {
        return getMapper().selectOneById(id);

    }

    @Override
    public TableDataInfo<TestCommon> selectPage(PageDomain pageDomain, TestCommon testCommon) {
        Page<TestCommon> page = buildQuery(testCommon).page(new Page<>(pageDomain.getPageNum(), pageDomain.getPageSize()));
        if (CollUtil.isEmpty(page.getRecords())) {
            page.setRecords(Collections.emptyList());
        }
        return PageUtils.build(page);
    }

    @Override
    public List<TestCommon> selectList(TestCommon testCommon) {
        return buildQuery(testCommon).list();
    }

    public QueryChain<TestCommon> buildQuery(TestCommon testCommon) {
        return this.queryChain()
                .where(test_common.title.eq(testCommon.getTitle()))
                .and(test_common.level.eq(testCommon.getLevel()))
                .and(test_common.send_doc_no.eq(testCommon.getSendDocNo()))
                .and(test_common.send_doc_unit.eq(testCommon.getSendDocUnit()))
                .and(test_common.publish_time.eq(testCommon.getPublishTime()))
                .and(test_common.deadline.eq(testCommon.getDeadline()))
                .and(test_common.label.eq(testCommon.getLabel()))
                .and(test_common.content.eq(testCommon.getContent()))
                .and(test_common.money.eq(testCommon.getMoney()))
                .and(test_common.views.eq(testCommon.getViews()))
                .and(test_common.new_file_id.eq(testCommon.getNewFileId()))
                .and(test_common.image_id.eq(testCommon.getImageId()));
    }

    @Override
    public int insert(TestCommon testCommon) {
        return getMapper().insertSelective(testCommon);
    }

    @Override
    public int update(TestCommon testCommon) {
        return getMapper().update(testCommon);
    }

    @Override
    public int deleteByIds(Long[] ids) {
        return getMapper().deleteBatchByIds(Arrays.asList(ids));
    }
}
