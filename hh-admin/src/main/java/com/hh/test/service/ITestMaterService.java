package com.hh.test.service;

import com.hh.test.domain.TestMater;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.page.TableDataInfo;
import com.hh.mybatisflex.service.IBaseService;

import java.util.List;

/**
 * 主子演示Service接口
 *
 * @author hh
 */
public interface ITestMaterService extends IBaseService<TestMater> {
    /**
     * 查询主子演示
     *
     * @param id 主子演示主键
     * @return 主子演示
     */
    public TestMater selectById(Long id);

    /**
     * 分页查询主子演示列表
     *
     * @param pageDomain 分页对象
     * @param testMater 主子演示
     * @return 分页对象
     */
    TableDataInfo<TestMater> selectPage(PageDomain pageDomain, TestMater testMater);

    /**
     * 查询主子演示列表
     *
     * @param testMater 主子演示
     * @return 主子演示集合
     */
    public List<TestMater> selectList(TestMater testMater);

    /**
     * 新增主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    public int insert(TestMater testMater);

    /**
     * 修改主子演示
     *
     * @param testMater 主子演示
     * @return 结果
     */
    public int update(TestMater testMater);

    /**
     * 批量删除主子演示
     *
     * @param ids 需要删除的主子演示主键集合
     * @return 结果
     */
    public int deleteByIds(Long[] ids);

}
