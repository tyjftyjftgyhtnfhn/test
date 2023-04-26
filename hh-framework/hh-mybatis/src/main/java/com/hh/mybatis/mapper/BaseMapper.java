package com.hh.mybatis.mapper;

import com.hh.common.core.domain.BaseEntity;
import com.hh.mybatis.provider.BaseProvider;
import io.mybatis.mapper.base.EntityProvider;
import io.mybatis.mapper.example.Example;
import io.mybatis.mapper.logical.LogicalProvider;
import io.mybatis.provider.Caching;
import org.apache.ibatis.annotations.*;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * BaseMapper接口
 *
 * @author hh
 * @date 2023-03-17
 */
public interface BaseMapper<T extends BaseEntity>
{
    /**
     * 根据主键查询实体
     *
     * @param id 主键
     * @return 实体
     */
    @Lang(Caching.class)
    @SelectProvider(type = LogicalProvider.class, method = "selectByPrimaryKey")
    T selectById(Serializable id);

    /**
     * 保存实体
     *
     * @param entity 实体类
     * @return 1成功，0失败
     */
    @Lang(Caching.class)
    @InsertProvider(type = EntityProvider.class, method = "insertSelective")
    int insert(T entity);

    /**
     * 根据主键更新实体
     * // TODO min mapper 字符串判空有问题
     * @param entity 实体类
     * @return 1成功，0失败
     */
    @Lang(Caching.class)
    @UpdateProvider(type = LogicalProvider.class, method = "updateByPrimaryKeySelective")
    int updateById(T entity);

    /**
    * 根据主键删除
    *
    * @param id 主键
    * @return 1成功，0失败
    */
    @Lang(Caching.class)
    @DeleteProvider(type = LogicalProvider.class, method = "deleteByPrimaryKey")
    int deleteById(Serializable id);

    /**
     * 根据主键删除
     *
     * @param ids 主键
     * @return 1成功，0失败
     */
    @Lang(Caching.class)
    @DeleteProvider(type = BaseProvider.class, method = "deleteByIds")
    int deleteByIds(Collection<? extends Serializable> ids);

    /**
     * 查询列表
     * // TODO min mapper 查询条件改造
     * @param entity 实体列表
     * @return 集合
     */
    List<T> selectList(T entity);
    //
    // /**
    //  * 新增
    //  *
    //  * @param entity 实体
    //  * @return 结果
    //  */
    // int insert(T entity);
    //
    // /**
    //  * 根据id修改
    //  *
    //  * @param entity 实体
    //  * @return 结果
    //  */
    // int updateById(T entity);
}
