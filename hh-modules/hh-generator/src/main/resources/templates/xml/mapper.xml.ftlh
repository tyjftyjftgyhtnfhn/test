<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
"http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<mapper namespace="${packageName}.mapper.${ClassName}Mapper">

    <resultMap type="${ClassName}" id="${ClassName}Result">
<#list columns as column>
        <result property="${column.javaField}"    column="${column.columnName}"    />
</#list>
    </resultMap>
<#if table.sub>

    <resultMap id="${ClassName}${subClassName}Result" type="${ClassName}" extends="${ClassName}Result">
        <collection property="${subclassName}List" notNullColumn="sub_${subTable.pkColumn.columnName}" javaType="java.util.List" resultMap="${subClassName}Result" />
    </resultMap>

    <resultMap type="${subClassName}" id="${subClassName}Result">
<#list subTable.columns as column>
        <result property="${column.javaField}"    column="sub_${column.columnName}"    />
</#list>
    </resultMap>
</#if>

    <sql id="selectVo">
        select<#list columns as column> t.${column.columnName}<#if column_index + 1 != columns?size>,</#if></#list> from ${tableName} t
    </sql>

<#if table.sub>
    <select id="selectById" parameterType="${pkColumn.javaType}" resultMap="<#if table.sub>${ClassName}${subClassName}Result<#else>${ClassName}Result</#if>">
        select<#list columns as column> a.${column.columnName}<#if column_index + 1 !=  columns?size>,</#if></#list>,
              <#list subTable.columns as column> b.${column.columnName} as sub_${column.columnName}<#if column_index + 1 != subTable.columns?size>,</#if></#list>
        from ${tableName} a
             left join ${subTableName} b on b.${subTableFkName} = a.${pkColumn.columnName}
        where a.${pkColumn.columnName} = ${r"#"}{${pkColumn.javaField}}
    </select>
</#if>

<#if table.sub>

    <delete id="delete${subClassName}By${subTableFkClassName}s" parameterType="${pkColumn.javaType}">
        delete from ${subTableName} where ${subTableFkName} in
        <foreach item="${subTableFkclassName}" collection="list" open="(" separator="," close=")">
            ${r"#"}{${subTableFkclassName}}
        </foreach>
    </delete>

    <delete id="delete${subClassName}By${subTableFkClassName}" parameterType="${pkColumn.javaType}">
        delete from ${subTableName} where ${subTableFkName} = ${r"#"}{${subTableFkclassName}}
    </delete>

    <insert id="batch${subClassName}">
        insert into ${subTableName}(<#list subTable.columns as column> ${column.columnName}<#if column_index + 1 != subTable.columns?size>,</#if></#list>) values
		<foreach item="item" index="index" collection="list" separator=",">
            (<#list subTable.columns as column> ${r"#"}{item.${column.javaField}}<#if column_index + 1  !=  subTable.columns?size>,</#if></#list>)
        </foreach>
    </insert>
</#if>
</mapper>
