package ${packageName}.mapper;

import com.hh.mybatis.mapper.BaseMapper;
import ${packageName}.domain.${ClassName};
<#if table.sub>
import ${packageName}.domain.${subClassName};
</#if>

import java.io.Serializable;
import java.util.Collection;
import java.util.List;

/**
 * ${functionName}Mapper接口
 *
 * @author ${author}
 * @date ${datetime}
 */
public interface ${ClassName}Mapper extends BaseMapper<${ClassName}, ${pkColumn.javaType}>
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

    /**
     * 批量删除${subTable.functionName}
     *
     * @param ${pkColumn.javaField}s 需要删除的数据主键集合
     * @return 结果
     */
    int delete${subClassName}By${subTableFkClassName}s(Collection<? extends Serializable> ${pkColumn.javaField}s);

    /**
     * 批量新增${subTable.functionName}
     *
     * @param ${subclassName}List ${subTable.functionName}列表
     * @return 结果
     */
    int batch${subClassName}(List<${subClassName}> ${subclassName}List);


    /**
     * 通过${functionName}主键删除${subTable.functionName}信息
     *
     * @param ${pkColumn.javaField} ${functionName}ID
     * @return 结果
     */
    int delete${subClassName}By${subTableFkClassName}(Serializable ${pkColumn.javaField});
</#if>
}
