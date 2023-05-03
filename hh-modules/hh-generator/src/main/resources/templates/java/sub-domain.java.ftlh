package ${packageName}.domain;

<#list subImportList as import>
import ${import};
</#list>
import com.hh.common.core.domain.BaseEntity;
import com.hh.excel.poi.annotation.Excel;
import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Table;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * ${subTable.functionName}对象 ${subTableName}
 *
 * @author ${author}
 * @date ${datetime}
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Table(value = "${subTableName}")
public class ${subClassName} extends BaseEntity
{
    private static final long serialVersionUID = 1L;

<#list subTable.columns as column>
    <#if column.columnName != pkColumn.columnName>
        <#if !table.isSuperColumn(column.javaField)>
    /** ${column.columnComment} */
            <#assign parentheseIndex = column.columnComment?indexOf("（")>
            <#if parentheseIndex != -1>
                <#assign comment = column.columnComment?substring(0, parentheseIndex)>
            <#else>
                <#assign comment = column.columnComment>
            </#if>
            <#if parentheseIndex != -1>
    @Excel(name = "${comment}", readConverterExp = "${column.readConverterExp()}")
            <#elseIf column.javaType == 'Date'>
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "${comment}", width = 30, dateFormat = "yyyy-MM-dd")
            <#else>
    @Excel(name = "${comment}")
            </#if>
<#if column.javaField=='delFlag'>
    @Column(isLogicDelete = true)
</#if>
<#if column.javaField=='version'>
    @Column(version = true)
</#if>
    private ${column.javaType} ${column.javaField};

        </#if>
    </#if>
</#list>
}
