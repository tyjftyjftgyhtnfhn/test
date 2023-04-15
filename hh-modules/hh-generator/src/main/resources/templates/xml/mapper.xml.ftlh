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

    <select id="selectList" parameterType="${ClassName}" resultMap="${ClassName}Result">
        <include refid="selectVo"/>
        <where>
<#list  columns as column>
    <#assign  queryType = column.queryType>
    <#assign  javaField = column.javaField>
    <#assign  javaType = column.javaType>
    <#assign  columnName = column.columnName>
    <#assign  AttrName = column.javaField?substring(0,1)?upperCase + column.javaField?substring(1)>
    <#if column.query>
        <#if column.queryType == "EQ">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} = ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "NE">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} != ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "GT">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} &gt; ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "GTE">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} &gt;= ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "LT">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} &lt; ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "LTE">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} &lt;= ${r"#"}{${javaField}}</if>
        <#elseIf queryType == "LIKE">
            <if test="${javaField} != null <#if javaType == 'String' > and ${javaField?trim} != ''</#if>"> and t.${columnName} like concat('%', ${r"#"}{${javaField}}, '%')</if>
        <#elseIf queryType == "BETWEEN">
            <if test="params.begin${AttrName} != null and params.begin${AttrName} != '' and params.end${AttrName} != null and params.end${AttrName} != ''"> and t.${columnName} between ${r"#"}{params.begin${AttrName}} and ${r"#"}{params.end${AttrName}}</if>
        </#if>
    </#if>
</#list>
        </where>
    </select>

    <select id="selectById" parameterType="${pkColumn.javaType}" resultMap="<#if table.sub>${ClassName}${subClassName}Result<#else>${ClassName}Result</#if>">
<#if table.crud || table.tree>
        <include refid="selectVo"/>
        where t.${pkColumn.columnName} = ${r"#"}{${pkColumn.javaField}}
<#elseIf table.sub>
        select<#list columns as column> a.${column.columnName}<#if column_index + 1 !=  columns?size>,</#if></#list>,
              <#list subTable.columns as column> b.${column.columnName} as sub_${column.columnName}<#if column_index + 1 != subTable.columns?size>,</#if></#list>
        from ${tableName} a
             left join ${subTableName} b on b.${subTableFkName} = a.${pkColumn.columnName}
        where a.${pkColumn.columnName} = ${r"#"}{${pkColumn.javaField}}
</#if>
    </select>

    <select id="selectByIds" parameterType="${pkColumn.javaType}" resultMap="<#if table.sub>${ClassName}${subClassName}Result<#else>${ClassName}Result</#if>">
<#if table.crud || table.tree>
        <include refid="selectVo"/>
        where t.${pkColumn.columnName} in
        <foreach item="${pkColumn.javaField}" collection="list" open="(" separator="," close=")">
            ${r"#"}{${pkColumn.javaField}}
        </foreach>
</#if>
    </select>

    <insert id="insert" parameterType="${ClassName}">
        insert into ${tableName}
        <trim prefix="(" suffix=")" suffixOverrides=",">
<#list columns as column>
            <if test="${column.javaField} != null<#if column.javaType == 'String' && column.required> and ${column.javaField} != ''</#if>">${column.columnName},</if>
</#list>
         </trim>
        <trim prefix="values (" suffix=")" suffixOverrides=",">
<#list columns as column>
            <if test="${column.javaField} != null<#if column.javaType == 'String' && column.required> and ${column.javaField} != ''</#if>">${r"#"}{${column.javaField}},</if>
</#list>
         </trim>
    </insert>

    <update id="updateById" parameterType="${ClassName}">
        update ${tableName}
        <trim prefix="SET" suffixOverrides=",">
<#list columns as column>
<#if column.columnName != pkColumn.columnName>
            <if test="${column.javaField} != null<#if column.javaType == 'String' && column.required> and ${column.javaField} != ''</#if>">${column.columnName} = ${r"#"}{${column.javaField}},</if>
</#if>
</#list>
        </trim>
        where ${pkColumn.columnName} = ${r"#"}{${pkColumn.javaField}}
    </update>
	
    <update id="update" parameterType="${ClassName}">
        update ${tableName}
        <trim prefix="SET" suffixOverrides=",">
<#list columns as column>
<#if column.columnName != pkColumn.columnName>
            <if test="${column.javaField} != null<#if column.javaType == 'String' && column.required> and ${column.javaField} != ''</#if>">${column.columnName} = ${r"#"}{${column.javaField}},</if>
</#if>
</#list>
        </trim>
    </update>	

    <delete id="deleteById" parameterType="${pkColumn.javaType}">
        delete from ${tableName} where ${pkColumn.columnName} = ${r"#"}{${pkColumn.javaField}}
    </delete>

    <delete id="deleteByIds" parameterType="${pkColumn.javaType}">
        delete from ${tableName} where ${pkColumn.columnName} in
        <foreach item="${pkColumn.javaField}" collection="list" open="(" separator="," close=")">
            ${r"#"}{${pkColumn.javaField}}
        </foreach>
    </delete>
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
