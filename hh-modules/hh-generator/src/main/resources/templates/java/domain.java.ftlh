package ${packageName}.domain;

<#list  importList as import>
import ${import};
</#list>
import com.hh.excel.poi.annotation.Excel;
import lombok.Data;
import lombok.EqualsAndHashCode;
<#if table.crud || table.sub>
import com.hh.common.core.domain.BaseEntity;
<#elseif table.tree>
import com.hh.common.core.domain.TreeEntity;
</#if>

/**
 * ${functionName}对象 ${tableName}
 *
 * @author ${author}
 * @date ${datetime}
 */
<#if table.crud || table.sub>
    <#assign Entity="BaseEntity">
<#elseif table.tree>
    <#assign Entity="TreeEntity">
</#if>
@Data
@EqualsAndHashCode(callSuper = true)
public class ${ClassName} extends ${Entity}
{
    private static final long serialVersionUID = 1L;

<#list columns as column>
    <#if column.columnName != pkColumn.columnName>
        <#if !table.isSuperColumn(column.javaField)>
    /** ${column.columnComment} */
            <#if column.list>
                <#assign parentheseIndex = column.columnComment?index_of("（")>
                <#if parentheseIndex != -1>
                    <#assign comment = column.columnComment?substring(0, parentheseIndex)>
                <#else>
                    <#assign comment = column.columnComment>
                </#if>
                <#if parentheseIndex != -1>
    @Excel(name = "${comment}", readConverterExp = "${column.readConverterExp()}")
                <#elseif column.columnType == 'date'>
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "${comment}", width = 30, dateFormat = "yyyy-MM-dd")
                <#elseif column.columnType == 'datetime'>
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "${comment}", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
                <#else>
    @Excel(name = "${comment}")
                </#if>
            </#if>
    private ${column.javaType} ${column.javaField};

        </#if>
    </#if>
</#list>
<#if table.sub>
    /** ${table.subTable.functionName}信息 */
    private List<${subClassName}> ${subclassName}List;

</#if>
}
