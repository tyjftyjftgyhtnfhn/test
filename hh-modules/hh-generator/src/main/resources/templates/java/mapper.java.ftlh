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

}
