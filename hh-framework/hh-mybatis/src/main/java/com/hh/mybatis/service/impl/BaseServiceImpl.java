package com.hh.mybatis.service.impl;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.ObjectUtil;
import com.hh.common.core.domain.BaseEntity;
import com.hh.common.utils.spring.SpringUtils;
import com.hh.mybatis.handler.DataFillHandler;
import com.hh.mybatis.mapper.BaseMapper;
import com.hh.mybatis.service.IBaseService;
import io.mybatis.mapper.example.ExampleWrapper;
import org.apache.ibatis.session.ExecutorType;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.springframework.aop.framework.AopProxyUtils;

import javax.annotation.Resource;
import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * BaseService层处理
 *
 * @author hh
 * @date 2023-03-17
 */
public abstract class BaseServiceImpl<T extends BaseEntity, I extends Serializable> implements IBaseService<T, I> {
    @Resource
    private SqlSessionFactory sqlSessionFactory;

    public <T extends BaseEntity, M extends BaseMapper<T, I>> Class<M> getMapperTarget(M mapper) {
        Class<M> mapperClass = null;
        Class<?>[] classes = AopProxyUtils.proxiedUserInterfaces(mapper);
        if (classes.length > 0) {
            mapperClass = (Class<M>) classes[0];
        }
        return mapperClass;
    }

    protected abstract BaseMapper<T, I> getBaseMapper();

    private Class<BaseMapper<T, I>> currentMapperClass() {
        return getMapperTarget(getBaseMapper());
    }

    /**
     * 根据id查询
     *
     * @param id 主键
     * @return 实体
     */
    @Override
    public T selectById(I id) {
        return getBaseMapper().selectById(id);
    }

    /**
     * 查询列表
     *
     * @param entity 实体列表
     * @return 集合
     */
    @Override
    public List<T> selectList(T entity) {
        List<T> list = buildExample(entity).list();
        if (CollUtil.isEmpty(list)) {
            return CollUtil.newArrayList();
        }
        return list;
    }

    /**
     * 查询一条记录
     *
     * @param entity 实体列表
     * @return 结果
     */
    @Override
    public T selectOne(T entity) {
        List<T> list = selectList(entity);
        return CollUtil.isEmpty(list) ? null: list.get(0);
    }

    /**
     * 新增
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int insert(T entity) {

        DataFillHandler dataFillHandler = SpringUtils.getBeanNoException(DataFillHandler.class);
        if (ObjectUtil.isNotNull(dataFillHandler)) {
            dataFillHandler.insertFill(entity);
        }
        return getBaseMapper().insert(entity);
    }

    /**
     * 先校验后修改
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int save(T entity) {

        checkSave(entity);
        return insert(entity);
    }

    /**
     * 新增前校验
     * @param entity
     */
    protected void checkSave(T entity)
    {

    }

    /**
     * 根据id修改
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int updateById(T entity) {
        DataFillHandler dataFillHandler = SpringUtils.getBeanNoException(DataFillHandler.class);
        if (ObjectUtil.isNotNull(dataFillHandler)) {
            dataFillHandler.updateFill(entity);
        }
        return getBaseMapper().updateById(entity);
    }

    /**
     * 先校验后修改
     *
     * @param entity 实体
     * @return 结果
     */
    @Override
    public int edit(T entity)
    {
        checkEdit(entity);
        return updateById(entity);
    }

    public void checkEdit(T entity)
    {

    }

    /**
     * 根据id删除
     *
     * @param id 主键
     * @return 结果
     */
    @Override
    public int deleteById(I id) {
        return getBaseMapper().deleteById(id);
    }

    /**
     * 根据ids批量删除
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    @Override
    public int deleteByIds(Collection<I> ids) {
        return getBaseMapper().deleteByIds(ids);
    }

    /**
     * 批量新增
     *
     * @param list
     */
    @Override
    public void batchInsert(final List<T> list) {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false)) {
            DataFillHandler dataFillHandler = SpringUtils.getBeanNoException(DataFillHandler.class);
            BaseMapper mapper = session.getMapper(currentMapperClass());
            int batch = 0;
            for (T record : list) {
                if (ObjectUtil.isNotNull(dataFillHandler)) {
                    dataFillHandler.insertFill(record);
                }
                mapper.insert(record);
                batch++;
                if (batch == 800) {
                    session.commit();
                    session.clearCache();
                    batch = 0;
                }
            }
            session.commit();
        }
    }

    /**
     * TODO min 批量更新性能提升不大，待跟进处理
     * 批量更新
     *
     * @param list
     */
    @Override
    public void batchUpdate(final List<T> list) {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false)) {
            DataFillHandler dataFillHandler = SpringUtils.getBeanNoException(DataFillHandler.class);
            BaseMapper mapper = session.getMapper(currentMapperClass());
            int batch = 0;
            for (T record : list) {
                if (ObjectUtil.isNotNull(dataFillHandler)) {
                    dataFillHandler.updateFill(record);
                }
                mapper.updateById(record);
                batch++;
                if (batch == 800) {
                    session.commit();
                    session.clearCache();
                    batch = 0;
                }
            }
            session.commit();
        }
    }

    /**
     * 批量更新删除 此方法防止用deleteByIds时候，in中id集合超长
     *
     * @param ids
     */
    @Override
    public void batchDelete(final Collection<I> ids) {
        if (CollUtil.isEmpty(ids)) {
            return;
        }
        try (SqlSession session = sqlSessionFactory.openSession(ExecutorType.BATCH, false)) {
            BaseMapper mapper = session.getMapper(currentMapperClass());
            int batch = 0;
            for (Serializable record : ids) {
                mapper.deleteById(record);
                batch++;
                if (batch == 800) {
                    session.commit();
                    session.clearCache();
                    batch = 0;
                }
            }
            session.commit();
        }
    }
}
