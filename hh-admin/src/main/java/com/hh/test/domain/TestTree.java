package com.hh.test.domain;

import com.hh.excel.poi.annotation.Excel;
import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.provider.Entity;
import lombok.Data;
import lombok.EqualsAndHashCode;
import javax.validation.constraints.*;
import com.hh.common.core.domain.TreeEntity;

/**
 * 测试树对象 test_tree
 *
 * @author hh
 * @date 2023-04-09
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Entity.Table(value = "test_tree")
public class TestTree extends TreeEntity
{
    private static final long serialVersionUID = 1L;

    /** 值 */
    @Excel(name = "值")
    @Size(max = 255, message = "值长度不能超过255")
    private String treeName;

    /** 版本 */
    @Excel(name = "版本")
    private Long version;

    /** 删除标志（0代表存在 2代表删除） */
    @LogicalColumn(delete = "2")
    @Entity.Column(updatable = false, insertable = false)
    private String delFlag;

}
