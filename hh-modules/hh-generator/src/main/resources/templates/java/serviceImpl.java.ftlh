package ${packageName}.service.impl;

import com.hh.mybatis.service.impl.BaseServiceImpl;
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

import javax.annotation.Resource;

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

    @Override
    public ${ClassName}Mapper getBaseMapper() {
        return ${className}Mapper;
    }
}
