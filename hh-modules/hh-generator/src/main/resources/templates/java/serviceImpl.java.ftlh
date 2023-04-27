package ${packageName}.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
<#if table.sub>
import com.hh.common.utils.DateUtils;
import com.hh.common.utils.StringUtils;
</#if>
import com.hh.mybatis.service.impl.BaseServiceImpl;
<#if table.sub>
import com.hh.security.utils.SecurityUtils;
</#if>
<#list columns as column>
    <#if column.javaField == 'createTime' || column.javaField == 'updateTime'>
        <#break>
    </#if>
</#list>
import org.springframework.stereotype.Service;
<#if table.sub>
import ${packageName}.domain.${subClassName};
</#if>
import ${packageName}.mapper.${ClassName}Mapper;
import ${packageName}.domain.${ClassName};
import ${packageName}.service.I${ClassName}Service;
<#if table.sub>
import org.springframework.transaction.annotation.Transactional;
</#if>

import javax.annotation.Resource;
<#if table.sub>
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.List;
</#if>
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
        import java.util.Map;
    </#if>
</#list>

/**
 * ${functionName}Service业务层处理
 *
 * @author ${author}
 * @date ${datetime}
 */
@Service
public class ${ClassName}ServiceImpl extends BaseServiceImpl<${ClassName}, ${pkColumn.javaType}> implements I${ClassName}Service
{
    @Resource
    private ${ClassName}Mapper ${className}Mapper;

    @Override
    public ${ClassName}Mapper getBaseMapper() {
        return ${className}Mapper;
    }

    @Override
    public ExampleWrapper<${ClassName}, ${pkColumn.javaType}> buildExample(${ClassName} ${className}) {
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
        Map<String, Object> params = ${className}.getParams();
        <#break/>
    </#if>
</#list>
        ExampleWrapper<${ClassName}, ${pkColumn.javaType}> wrapper = ${className}Mapper.wrapper();
<#list columns as column>
    <#if column.query>
        <#assign  queryType = column.queryType>
        <#assign  javaType = column.javaType>
        <#assign  AttrName = column.javaField?substring(0,1)?upperCase + column.javaField?substring(1)>
        <#import "/templates/function/util.ftlh" as util>
        <#if  queryType != "BETWEEN">
        wrapper.${util.querWay(queryType)}(${util.getCondition(javaType  className AttrName)}, ${ClassName}::get${AttrName}, ${className}.get${AttrName}());
        <#elseIf  queryType == "BETWEEN">
        wrapper.between(!ObjectUtil.hasNull(params.get("begin${AttrName}"), params.get("end${AttrName}")),
            ${ClassName}::get${AttrName} ,params.get("begin${AttrName}"), params.get("end${AttrName}"));
        </#if>
    </#if>
</#list>
        return wrapper;
    }
skip_describe
<#if table.sub>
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
    public int update(${ClassName} ${className})
    {
        ${className}Mapper.delete${subClassName}By${subTableFkClassName}(${className}.get${pkColumn.capJavaField}());
        insert${subClassName}(${className});
        return super.update(${className});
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
        ${className}Mapper.delete${subClassName}By${subTableFkClassName}s(${pkColumn.javaField}s);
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
        ${className}Mapper.delete${subClassName}By${subTableFkClassName}(${pkColumn.javaField});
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
        if (StringUtils.isNotNull(${subclassName}List))
        {
            List<${subClassName}> list = new ArrayList<>();
            for (${subClassName} ${subclassName} : ${subclassName}List)
            {
                Date date = ObjectUtil.isNotNull(${subclassName}.getCreateTime())
                        ? ${subclassName}.getCreateTime() : DateUtils.getNowDate();
                String username = StringUtils.isNotBlank(testSub.getCreateBy())
                        ? ${subclassName}.getCreateBy() : SecurityUtils.getUsernameNe();

                ${subclassName}.set${subTableFkClassName}(${pkColumn.javaField});
                ${subclassName}.setCreateTime(date);
                ${subclassName}.setUpdateTime(date);
                ${subclassName}.setCreateBy(username);
                ${subclassName}.setUpdateBy(username);
                ${subclassName}.setDelFlag("0");
                list.add(${subclassName});
            }
            if (list.size() > 0)
            {
                ${className}Mapper.batch${subClassName}(list);
            }
        }
    }
</#if>
}
