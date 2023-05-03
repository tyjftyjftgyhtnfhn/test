package ${packageName}.mapper;

import ${packageName}.domain.${ClassName};
<#if table.sub>
import ${packageName}.domain.${subClassName};
</#if>
import com.mybatisflex.core.BaseMapper;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * ${functionName}Mapper接口
 *
 * @author ${author}
 * @date ${datetime}
 */
public interface ${ClassName}Mapper extends BaseMapper<${ClassName}>
{
<#if table.sub>

    /**
     * 根据${pkColumn.javaField}查询
     *
     * @param ${pkColumn.javaField} 主键
     * @return 实体
     */
    @Override
    ${ClassName} selectById(${pkColumn.javaType} ${pkColumn.javaField});
</#if>
}
