package com.hh.test.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 常规演示对象 test_common
 *
 * @author hh
 * @date 2023-04-05
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class TestCommon extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 标题 */
    @Excel(name = "标题")
    private String title;

    /** 级别 */
    @Excel(name = "级别")
    private Long level;

    /** 发文字号 */
    @Excel(name = "发文字号")
    private String sendDocNo;

    /** 发文单位 */
    @Excel(name = "发文单位")
    private String sendDocUnit;

    /** 发布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date publishTime;

    /** 截至日期 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "截至日期", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date deadline;

    /** 标签 */
    @Excel(name = "标签")
    private String label;

    /** 文章内容 */
    @Excel(name = "文章内容")
    private String content;

    /** 金额 */
    @Excel(name = "金额")
    private BigDecimal money;

    /** 阅读次数 */
    @Excel(name = "阅读次数")
    private Long views;

    /** 附件 */
    @Excel(name = "附件")
    private String newfileId;

    /** 图片 */
    @Excel(name = "图片")
    private String imageId;

}
