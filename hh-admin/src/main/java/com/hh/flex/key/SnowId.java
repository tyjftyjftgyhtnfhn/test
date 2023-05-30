package com.hh.flex.key;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.core.domain.BaseEntity;
import com.hh.common.utils.uuid.IdUtils;
import com.mybatisflex.core.keygen.IKeyGenerator;
import com.mybatisflex.core.keygen.impl.SnowFlakeIDKeyGenerator;

/**
 * @description:  雪花算法
 * @author minliuhua
 * @date: 2023/5/28 22:29
 */
public class SnowId implements IKeyGenerator {

    @Override
    public Object generate(Object entity, String keyColumn) {
        BaseEntity baseEntity = (BaseEntity) entity;
        if (ObjectUtil.isNotNull(baseEntity.getId())) {
            return baseEntity.getId();
        }
        return IdUtils.snowflakeId();
    }
}
