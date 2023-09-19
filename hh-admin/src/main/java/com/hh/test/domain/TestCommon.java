package com.hh.test.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Table;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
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
@ApiModel("常规演示对象")
@Table(value = "test_common")
public class TestCommon extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    @Column(isLogicDelete = true)
    private String delFlag;

    /**
     * 标题
     */
    @ApiModelProperty(value = "标题")
    @Excel(name = "标题")
    @NotBlank(message = "业务id不能为空")
    @Size(max = 64, message = "标题长度不能超过64")
    private String title;

    /**
     * 级别（取数据字典）
     */
    @ApiModelProperty(value = "级别（取数据字典）")
    @Excel(name = "级别", readConverterExp = "取=数据字典")
    private Long level;

    /**
     * 发文字号
     */
    @ApiModelProperty(value = "发文字号")
    @Excel(name = "发文字号")
    @Size(max = 64, message = "发文字号长度不能超过64")
    private String sendDocNo;

    /**
     * 发文单位
     */
    @ApiModelProperty(value = "发文单位")
    @Excel(name = "发文单位")
    @Size(max = 64, message = "发文单位长度不能超过64")
    private String sendDocUnit;

    /**
     * 发布时间
     */
    @ApiModelProperty(value = "发布时间")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date publishTime;

    /**
     * 截至日期
     */
    @ApiModelProperty(value = "截至日期")
    @Excel(name = "截至日期", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date deadline;

    /**
     * 标签
     */
    @ApiModelProperty(value = "标签")
    @Excel(name = "标签")
    private String label;

    /**
     * 文章内容
     */
    @ApiModelProperty(value = "文章内容")
    @Excel(name = "文章内容")
    private String content;

    /**
     * 金额
     */
    @ApiModelProperty(value = "金额")
    @Excel(name = "金额")
    private BigDecimal money;

    /**
     * 阅读次数
     */
    @ApiModelProperty(value = "阅读次数")
    @Excel(name = "阅读次数")
    private Long views;

    /**
     * 附件
     */
    @ApiModelProperty(value = "附件")
    @Excel(name = "附件")
    @Size(max = 100, message = "附件长度不能超过100")
    @Column("newfileId")
    private String newfileId;

    /**
     * 图片
     */
    @ApiModelProperty(value = "图片")
    @Excel(name = "图片")
    @Size(max = 100, message = "图片长度不能超过100")
    @Column("imageId")
    private String imageId;

}
