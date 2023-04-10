package com.hh.handler;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.http.HttpStatus;
import com.hh.common.core.domain.BaseEntity;
import com.hh.common.exception.ServiceException;
import com.hh.common.utils.StringUtils;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.mybatis.handler.DataFillHandler;
import com.hh.security.utils.SecurityUtils;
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
                BaseEntity entity = (BaseEntity) object;
                if (Objects.isNull(entity.getId()))
                {
                    entity.setId(IdUtils.snowflakeId());
                }
                Date date = ObjectUtil.isNotNull(entity.getCreateTime())
                        ? entity.getCreateTime() : new Date();
                entity.setCreateTime(date);
                entity.setUpdateTime(date);

                String username = StringUtils.isNotBlank(entity.getCreateBy())
                        ? entity.getCreateBy() : SecurityUtils.getUsernameNe();
                entity.setCreateBy(username);
                entity.setUpdateBy(username);

            }
        } catch (Exception e) {
            throw new ServiceException("新增自动注入异常 => " + e.getMessage(), HttpStatus.HTTP_UNAUTHORIZED);
        }
    }

    @Override
    public void updateFill(Object object) {
        try {
            if (ObjectUtil.isNotNull(object)) {
                BaseEntity entity = (BaseEntity) object;
                entity.setUpdateBy(SecurityUtils.getUsernameNe());
                entity.setUpdateTime(new Date());
            }
        } catch (Exception e) {
            throw new ServiceException("修改自动注入异常 => " + e.getMessage(), HttpStatus.HTTP_UNAUTHORIZED);
        }
    }
}
