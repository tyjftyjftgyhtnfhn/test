package com.hh.mybatis.keysql;

import com.hh.common.utils.uuid.IdUtils;
import io.mybatis.provider.EntityColumn;
import io.mybatis.provider.EntityTable;
import io.mybatis.provider.keysql.GenId;

/**
 * @description:  雪花算法GenId
 * @author minliuhua
 * @date: 2023/4/26 15:36
 */
public class SnowflakeId implements GenId<Long> {
    @Override
    public Long genId(EntityTable table, EntityColumn column) {
      return IdUtils.snowflakeId();
    }
}
