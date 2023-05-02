package com.hh.mybatis.service;

import com.hh.common.core.domain.BaseEntity;
import com.hh.mybatis.domain.PageQuery;
import com.mybatisflex.core.paginate.Page;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * Service接口
 *
 * @author hh
 * @date 2023-03-17
 */
public interface IBaseService<T extends BaseEntity>
{

    /**
     * 根据id查询
     *
     * @param id 主键
     * @return 实体
     */
    T selectById(Serializable id);

    /**
     * 查询列表
     *
     * @param entity 实体列表
     * @return
     */
    Page<T> selectPage(PageQuery pageQuery, T entity);

    /**
     * 查询列表
     *
     * @param entity 实体列表
     * @return 集合
     */
    List<T> selectList(T entity);

    // /**
    //  * selectList 查询条件
    //  * @param entity
    //  * @return
    //  */
    // ExampleWrapper<T,I> buildExample(T entity);

    /**
     * 查询一条记录
     *
     * @param entity 实体列表
     * @return 结果
     */
    T selectOne(T entity);

    /**
     * 新增
     *
     * @param entity 实体
     * @return 结果
     */
    int insert(T entity);

    /**
     * 新增
     * @param entity
     * @return
     */
    int save(T entity);

    /**
     * 根据id修改
     *
     * @param entity 实体
     * @return 结果
     */
    int updateById(T entity);

    /**
     * 先校验后修改
     *
     * @param entity 实体
     * @return 结果
     */
    int edit(T entity);

    /**
     * 根据id删除
     *
     * @param id 主键
     * @return 结果
     */
    int deleteById(Serializable id);

    /**
     * 根据ids批量删除
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    int deleteByIds(Collection<? extends Serializable> ids);

    /**
     * 批量新增
     * @param list
     */
    void batchInsert(List<T> list);

    /**
     * 批量更新
     * @param list
     */
    void batchUpdate(List<T> list);

    /**
     *
     * 批量更新
     * @param ids
     */
    void batchDelete(Collection<? extends Serializable> ids);

}
