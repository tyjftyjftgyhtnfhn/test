package com.hh.flow.handler;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.http.HttpStatus;
import com.hh.flow.exception.FlowException;
import com.hh.flow.orm.entity.FlowEntity;
import com.hh.flow.utils.IdUtils;
import org.springframework.stereotype.Component;

import java.util.Date;
import java.util.Objects;

/**
 * @description:  数据填充实现类
 * @author minliuhua
 * @date: 2023/4/1 15:50
 */
@Component
public class DataFillHandlerImpl implements DataFillHandler {
    @Override
    public void insertFill(Object object) {
        try {
            if (ObjectUtil.isNotNull(object)) {
                FlowEntity entity = (FlowEntity) object;
                if (Objects.isNull(entity.getId()))
                {
                    entity.setId(IdUtils.nextId());
                }
                Date date = ObjectUtil.isNotNull(entity.getCreateTime())
                        ? entity.getCreateTime() : new Date();
                entity.setCreateTime(date);
                entity.setUpdateTime(date);
            }
        } catch (Exception e) {
            throw new FlowException("新增自动注入异常 => " + e.getMessage(), HttpStatus.HTTP_UNAUTHORIZED);
        }
    }

    @Override
    public void updateFill(Object object) {
        try {
            if (ObjectUtil.isNotNull(object)) {
                FlowEntity entity = (FlowEntity) object;
                entity.setUpdateTime(new Date());
            }
        } catch (Exception e) {
            throw new FlowException("修改自动注入异常 => " + e.getMessage(), HttpStatus.HTTP_UNAUTHORIZED);
        }
    }
}
