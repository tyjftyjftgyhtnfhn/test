package ${packageName}.service.impl;

<#if table.sub>
import cn.hutool.core.collection.CollUtil;
</#if>
import cn.hutool.core.util.ObjectUtil;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
<#if table.sub>
import ${packageName}.domain.${subClassName};
</#if>
import ${packageName}.mapper.${ClassName}Mapper;
import ${packageName}.domain.${ClassName};
import ${packageName}.service.I${ClassName}Service;
<#if table.sub>
import ${packageName}.service.I${subClassName}Service;
</#if>
<#if table.sub>
import org.springframework.transaction.annotation.Transactional;
</#if>

import javax.annotation.Resource;

<#if table.sub>
import java.io.Serializable;
import java.util.Collection;
import java.util.List;
</#if>
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
import java.util.Map;
    </#if>
</#list>

import static ${packageName}.domain.tables.${ClassName}TableDef.${tableName};
<#if table.sub>
import static ${packageName}.domain.tables.${subClassName}TableDef.${subTableName};
</#if>

/**
 * ${functionName}Service业务层处理
 *
 * @author ${author}
 * @date ${datetime}
 */
@Service
public class ${ClassName}ServiceImpl extends BaseServiceImpl<${ClassName}> implements I${ClassName}Service
{
    @Resource
    private ${ClassName}Mapper ${className}Mapper;

<#if table.sub>
    @Resource
    private I${subClassName}Service ${subclassName}Service;

</#if>
    @Override
    public ${ClassName}Mapper getBaseMapper() {
        return ${className}Mapper;
    }

    @Override
    public QueryWrapper buildWrapper(${ClassName} ${className}) {
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
        Map<String, Object> params = ${className}.getParams();
        <#break/>
    </#if>
</#list>
        QueryWrapper query = QueryWrapper.create()
<#assign  endNum = 0>
<#list columns as column>
    <#if column.query>
        <#assign  endNum = endNum + 1>
    </#if>
</#list>
<#assign  connection = 'where'>
<#assign  queryNum = 0>
<#list columns as column>
    <#if column.query>
        <#assign  queryNum = queryNum + 1>
        <#assign  queryType = column.queryType>
        <#assign  javaType = column.javaType>
        <#assign  AttrName = column.javaField?substring(0,1)?upperCase + column.javaField?substring(1)>
        <#import "/templates/function/util.ftlh" as util>
        <#if connection == 'where'>
            <#assign  connection = 'and'>
        </#if>
        <#if  queryType != "BETWEEN">
            .${connection}(${tableName}.${column.columnName}.${util.queryWay(queryType)}(${className}.get${AttrName}()))<#if queryNum == endNum>;</#if>
        <#else>
            .${connection}(${tableName}.${column.columnName}.between(params.get("begin${AttrName}"), params.get("end${AttrName}"))
                .when(!ObjectUtil.hasNull(params.get("begin${AttrName}"), params.get("end${AttrName}"))))<#if queryNum == endNum>;</#if>
        </#if>
    </#if>
</#list>
        return query;
    }

<#if table.sub>
    /**
    * 根据${pkColumn.javaField}查询
    *
    * @param ${pkColumn.javaField} 主键
    * @return 实体
    */
    @Override
    public ${ClassName} selectBy${pkColumn.capJavaField}(Serializable ${pkColumn.javaField}) {
        ${ClassName} ${className} = super.selectBy${pkColumn.capJavaField}(${pkColumn.javaField});
        List<${subClassName}> ${subclassName}List = ${subclassName}Mapper.selectListByCondition(${subTableName}.${subTableFkName}.eq(${className}.get${pkColumn.capJavaField}()));
        ${className}.set${subClassName}List(${subclassName}List);
        return ${className};
    }

    /**
     * 新增${functionName}
     *
     * @param ${className} ${functionName}
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int insert(${ClassName} ${className})
    {
        int rows = super.insert(${className});
        insert${subClassName}(${className});
        return rows;
    }

    /**
     * 修改${functionName}
     *
     * @param ${className} ${functionName}
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int updateBy${pkColumn.capJavaField}(${ClassName} ${className})
    {
        ${subclassName}Mapper.deleteByCondition(${subTableName}.${subTableFkName}.eq(${className}.get${pkColumn.capJavaField}()));
        insert${subClassName}(${className});
        return super.updateBy${pkColumn.capJavaField}(${className});
    }

    /**
     * 批量删除${functionName}
     *
     * @param ${pkColumn.javaField}s 需要删除的${functionName}主键
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int deleteBy${pkColumn.capJavaField}s(Collection<? extends Serializable> ${pkColumn.javaField}s)
    {
        ${subclassName}Mapper.deleteByCondition(${subTableName}.${subTableFkName}.in(${pkColumn.javaField}s));
        return super.deleteByIds(${pkColumn.javaField}s);
    }

    /**
     * 删除${functionName}信息
     *
     * @param ${pkColumn.javaField} ${functionName}主键
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public int deleteBy${pkColumn.capJavaField}(Serializable ${pkColumn.javaField})
    {
        ${subclassName}Mapper.deleteByCondition(${subTableName}.${subTableFkName}.eq(${pkColumn.javaField}));
        return super.deleteById(${pkColumn.javaField});
    }

    /**
     * 新增${subTable.functionName}信息
     *
     * @param ${className} ${functionName}对象
     */
    private void insert${subClassName}(${ClassName} ${className})
    {
        List<${subClassName}> ${subclassName}List = ${className}.get${subClassName}List();
        ${pkColumn.javaType} ${pkColumn.javaField} = ${className}.get${pkColumn.capJavaField}();
        if (CollUtil.isNotEmpty(${subclassName}List))
        {
            for (${subClassName} ${subclassName} : ${subclassName}List)
            {
                ${subclassName}.set${subTableFkClassName}(${pkColumn.javaField});
            }
            if (CollUtil.isNotEmpty(${subclassName}List))
            {
                ${subclassName}Service.batchInsert(${subclassName}List);
            }
        }
    }
</#if>
}
