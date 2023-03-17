package com.hh.system.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.common.annotation.Excel;
import com.hh.common.core.domain.BaseEntity;
import io.swagger.annotations.ApiModelProperty;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 常规演示对象 test_common
 *
 * @author hh
 * @date 2023-03-17
 */
public class TestCommon extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    @ApiModelProperty("ID")
    private Long id;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 标题 */
    @Excel(name = "标题")
    @ApiModelProperty("标题")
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
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "截至日期", width = 30, dateFormat = "yyyy-MM-dd")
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

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setDelFlag(String delFlag)
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag()
    {
        return delFlag;
    }
    public void setTitle(String title)
    {
        this.title = title;
    }

    public String getTitle()
    {
        return title;
    }
    public void setLevel(Long level)
    {
        this.level = level;
    }

    public Long getLevel()
    {
        return level;
    }
    public void setSendDocNo(String sendDocNo)
    {
        this.sendDocNo = sendDocNo;
    }

    public String getSendDocNo()
    {
        return sendDocNo;
    }
    public void setSendDocUnit(String sendDocUnit)
    {
        this.sendDocUnit = sendDocUnit;
    }

    public String getSendDocUnit()
    {
        return sendDocUnit;
    }
    public void setPublishTime(Date publishTime)
    {
        this.publishTime = publishTime;
    }

    public Date getPublishTime()
    {
        return publishTime;
    }
    public void setDeadline(Date deadline)
    {
        this.deadline = deadline;
    }

    public Date getDeadline()
    {
        return deadline;
    }
    public void setLabel(String label)
    {
        this.label = label;
    }

    public String getLabel()
    {
        return label;
    }
    public void setContent(String content)
    {
        this.content = content;
    }

    public String getContent()
    {
        return content;
    }
    public void setMoney(BigDecimal money)
    {
        this.money = money;
    }

    public BigDecimal getMoney()
    {
        return money;
    }
    public void setViews(Long views)
    {
        this.views = views;
    }

    public Long getViews()
    {
        return views;
    }
    public void setNewfileId(String newfileId)
    {
        this.newfileId = newfileId;
    }

    public String getNewfileId()
    {
        return newfileId;
    }
    public void setImageId(String imageId)
    {
        this.imageId = imageId;
    }

    public String getImageId()
    {
        return imageId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("delFlag", getDelFlag())
            .append("title", getTitle())
            .append("level", getLevel())
            .append("sendDocNo", getSendDocNo())
            .append("sendDocUnit", getSendDocUnit())
            .append("publishTime", getPublishTime())
            .append("deadline", getDeadline())
            .append("label", getLabel())
            .append("content", getContent())
            .append("money", getMoney())
            .append("views", getViews())
            .append("newfileId", getNewfileId())
            .append("imageId", getImageId())
            .toString();
    }
}
