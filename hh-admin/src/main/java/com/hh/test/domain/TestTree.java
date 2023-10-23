package com.hh.test.domain;

import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Table;
import lombok.Data;
import lombok.EqualsAndHashCode;
import javax.validation.constraints.*;
import com.hh.common.core.domain.TreeEntity;

/**
 * 测试树对象 test_tree
 *
 * @author hh
 * @date 2023-10-24
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Table(value = "test_tree")
public class TestTree extends TreeEntity
{
    private static final long serialVersionUID = 1L;

    /** 值 */
    @Size(max = 255, message = "值长度不能超过255")
    private String treeName;

    /** 版本 */
    @Column(version = true)
    private Long version;

    /** 删除标志 */
    @Column(isLogicDelete = true)
    private Long delFlag;

}
