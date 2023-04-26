package com.hh.mybatis.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.core.domain.BaseEntity;
import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.provider.Entity;
import io.mybatis.provider.Style;
import lombok.Data;
import lombok.EqualsAndHashCode;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 常规演示对象 test_common
 *
 * @author hh
 * @date 2023-04-09
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Entity.Table(value = "test_common")
public class TestCommon extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 删除标志（0代表存在 2代表删除） */
    @LogicalColumn(delete = "2")
    @Entity.Column(updatable = false, insertable = false)
    private String delFlag;

    /** 标题 */
    @NotBlank(message = "业务id不能为空")
    @Size(max = 64, message = "标题长度不能超过64")
    private String title;

    /** 级别（取数据字典） */
    private Long level;

    /** 发文字号 */
    @Size(max = 64, message = "发文字号长度不能超过64")
    private String sendDocNo;

    /** 发文单位 */
    @Size(max = 64, message = "发文单位长度不能超过64")
    private String sendDocUnit;

    /** 发布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date publishTime;

    /** 截至日期 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date deadline;

    /** 标签 */
    private String label;

    /** 文章内容 */
    private String content;

    /** 金额 */
    private BigDecimal money;

    /** 阅读次数 */
    private Long views;

    /** 附件 */
    @Size(max = 100, message = "附件长度不能超过100")
    @Entity.Column(value = "newfileId")
    private String newfileId;

    /** 图片 */
    @Size(max = 100, message = "图片长度不能超过100")
    @Entity.Column(value = "imageId")
    private String imageId;

}
