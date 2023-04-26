package com.hh.test.domain;

import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.provider.Entity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 子对象 test_sub
 *
 * @author hh
 * @date 2023-04-09
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Entity.Table(value = "test_sub")
public class TestSub extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 律师id */
    private Long id;

    /** 事务所id */
    @Excel(name = "事务所id")
    private Long legalId;

    /** 律师名称 */
    @Excel(name = "律师名称")
    private String lawyerName;

    /** 联系电话 */
    @Excel(name = "联系电话")
    private Long phone;

    /** 简介 */
    @Excel(name = "简介")
    private String briefIntroduction;

    /** 删除标志（0代表存在 2代表删除） */
    @LogicalColumn(delete = "2")
    @Entity.Column(updatable = false, insertable = false)
    private String delFlag;

}
