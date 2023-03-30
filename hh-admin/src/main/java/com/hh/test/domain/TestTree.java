package com.hh.test.domain;

import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.TreeEntity;

/**
 * 测试树对象 test_tree
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class TestTree extends TreeEntity
{
    private static final long serialVersionUID = 1L;

    /** 值 */
    @Excel(name = "值")
    private String treeName;

    /** 版本 */
    @Excel(name = "版本")
    private Long version;

    /** 删除标志 */
    private Long delFlag;

}
