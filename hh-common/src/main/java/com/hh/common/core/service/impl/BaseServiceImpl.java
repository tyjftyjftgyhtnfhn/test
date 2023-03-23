package com.hh.common.core.service.impl;

import cn.hutool.core.collection.CollUtil;
import com.hh.common.core.domain.BaseEntity;
import com.hh.common.core.mapper.BaseMapper;
import com.hh.common.core.service.IBaseService;
import com.hh.common.utils.DateUtils;
import com.hh.common.utils.SecurityUtils;
import com.hh.common.utils.reflect.ReflectUtils;
import org.apache.ibatis.session.ExecutorType;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import javax.annotation.Resource;
import java.io.Serializable;
import java.util.List;

/**
 * BaseService层处理
 *
 * @author hh
 * @date 2023-03-17
 */
public abstract class BaseServiceImpl<T extends BaseEntity> implements IBaseService<T>
{
    @Resource
    private SqlSessionFactory sqlSessionFactory;

    protected abstract BaseMapper<T> getBaseMapper();

    private Class<BaseMapper<T>> currentMapperClass() {
        return ReflectUtils.getMapperTarget(getBaseMapper());
    }
    /**
     * 根据id查询
     *
     * @param id 主键
     * @return 实体
     */
    @Override
    public T selectById(Serializable id)
    {
        return getBaseMapper().selectById(id);
    }

    /**
     * 查询列表
     *
     * @param entity 实体列表
     * @return 集合
     */
    @Override
    public List<T> selectList(T entity)
    {
        return getBaseMapper().selectList(entity);
    }

    /**
     * 新增
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int insert(T entity)
    {
        insertFill(entity);
        return getBaseMapper().insert(entity);
    }

    /**
     * 修改
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int update(T entity)
    {
        updateFill(entity);
        return getBaseMapper().update(entity);
    }

    /**
     * 根据id删除
     *
     * @param id 主键
     * @return 结果
     */
    @Override
    public int deleteById(Serializable id)
    {
        return getBaseMapper().deleteById(id);
    }

    /**
     * 根据ids批量删除
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    @Override
    public int deleteByIds(Serializable[] ids)
    {
        return getBaseMapper().deleteByIds(ids);
    }

    /**
     * 批量新增
     * @param list
     */
    @Override
    public void batchInsert(final List<T> list)
    {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false))
        {
            BaseMapper mapper = session.getMapper(currentMapperClass());
            int batch = 0;
            for (T record : list) {
                insertFill(record);
                mapper.insert(record);
                batch++;
                if (batch == 500) {
                    session.commit();
                    session.clearCache();
                    batch = 0;
                }
            }
            session.commit();
        }
    }

    /**
     * 批量更新
     * @param list
     */
    @Override
    public void batchUpdate(final List<T> list)
    {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false))
        {
            BaseMapper mapper = session.getMapper(currentMapperClass());
            int batch = 0;
            for (T record : list) {
                updateFill(record);
                mapper.update(record);
                batch++;
                if (batch == 1000) {
                    session.commit();
                    session.clearCache();
                    batch = 0;
                }
            }
            session.commit();
        }
    }

    // /**
    //  * 批量删除
    //  * @param list
    //  */
    // @Override
    // public void batchDelete(final List<Serializable> list)
    // {
    //     if (CollUtil.isEmpty(list)) {
    //         return;
    //     }
    //     try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false))
    //     {
    //         BaseMapper mapper = session.getMapper(currentMapperClass());
    //         int batch = 0;
    //         for (Serializable record : list) {
    //             mapper.deleteById(record);
    //             batch++;
    //             if (batch == 1000) {
    //                 session.commit();
    //                 session.clearCache();
    //                 batch = 0;
    //             }
    //         }
    //         session.commit();
    //     }
    // }

    /**
     * 新增填充
     * @param entity
     */
    private void insertFill(T entity) {
        entity.setCreateBy(SecurityUtils.getUsernameNe());
        entity.setCreateTime(DateUtils.getNowDate());
    }

    /**
     * 设置更新常用参数
     * @param entity
     */
    private void updateFill(T entity) {
        entity.setUpdateBy(SecurityUtils.getUsernameNe());
        entity.setUpdateTime(DateUtils.getNowDate());
    }
}
