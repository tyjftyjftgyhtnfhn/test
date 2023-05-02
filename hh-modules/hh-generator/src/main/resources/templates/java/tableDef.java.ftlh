package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
* ${functionName}表tableDef
* default_columns中不能放ignore、isLarge、isLogicDelete
* @author ${author}
* @date ${datetime}
*/
public class ${ClassName}TableDef extends TableDef {

    public static final ${ClassName}TableDef ${tableName} = new ${ClassName}TableDef("${tableName}");

<#import "/templates/function/util.ftlh" as util>
<#list columns as column>
    public QueryColumn ${column.columnName} = new QueryColumn(this, "${column.columnName}");
</#list>

    public QueryColumn[] default_columns = new QueryColumn[]{<#list columns as column> <#if column.javaField!='delFlag'>${column.columnName}<#if column_index + 1 != columns?size>,</#if></#if></#list>};
    public QueryColumn[] all_columns = new QueryColumn[]{<#list columns as column> ${column.columnName}<#if column_index + 1 != columns?size>,</#if></#list>};

    public ${ClassName}TableDef(String tableName) {
        super(tableName);
    }
}
