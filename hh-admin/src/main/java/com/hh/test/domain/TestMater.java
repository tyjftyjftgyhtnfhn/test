package com.hh.test.domain;

import java.util.List;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
import com.hh.common.core.domain.BaseEntity;

/**
 * 主子演示对象 test_mater
 *
 * @author hh
 * @date 2023-04-07
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class TestMater extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 律师所名称 */
    @Excel(name = "律师所名称")
    private String lawFirmName;

    /** 地址 */
    @Excel(name = "地址")
    private String address;

    /** logo图片id */
    @Excel(name = "logo图片id")
    private String fileId;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 状态 */
    @Excel(name = "状态")
    private Integer state;

    /** 发布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date publishTime;

    /** 子信息 */
    private List<TestSub> testSubList;

}
