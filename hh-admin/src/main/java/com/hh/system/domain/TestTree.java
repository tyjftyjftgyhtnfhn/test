package com.hh.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.hh.common.annotation.Excel;
import com.hh.common.core.domain.TreeEntity;

/**
 * 测试树对象 test_tree
 *
 * @author hh
 * @date 2023-03-23
 */
public class TestTree extends TreeEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 值 */
    @Excel(name = "值")
    private String treeName;

    /** 版本 */
    @Excel(name = "版本")
    private Long version;

    /** 删除标志 */
    private Long delFlag;

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setTreeName(String treeName)
    {
        this.treeName = treeName;
    }

    public String getTreeName()
    {
        return treeName;
    }
    public void setVersion(Long version)
    {
        this.version = version;
    }

    public Long getVersion()
    {
        return version;
    }
    public void setDelFlag(Long delFlag)
    {
        this.delFlag = delFlag;
    }

    public Long getDelFlag()
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("parentId", getParentId())
                .append("treeName", getTreeName())
                .append("version", getVersion())
                .append("createTime", getCreateTime())
                .append("createBy", getCreateBy())
                .append("updateTime", getUpdateTime())
                .append("updateBy", getUpdateBy())
                .append("delFlag", getDelFlag())
                .toString();
    }
}
