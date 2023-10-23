package ${packageName}.service.impl;

<#if table.crud || table.sub>
import cn.hutool.core.collection.CollUtil;
</#if>
<#list columns as column>
    <#if column.query>
        <#if  column.queryType == "BETWEEN">
import cn.hutool.core.util.ObjectUtil;
<#break>
        </#if>
    </#if>
</#list>
import ${packageName}.domain.${ClassName};
<#if table.sub>
import ${packageName}.domain.${subClassName};
</#if>
import ${packageName}.mapper.${ClassName}Mapper;
import ${packageName}.service.I${ClassName}Service;
<#if table.sub>
import ${packageName}.service.I${subClassName}Service;
</#if>
<#if table.crud || table.sub>
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.page.TableDataInfo;
</#if>
<#if table.exportEnable == 'Y'>
import com.hh.common.utils.uuid.IdUtils;
import com.hh.security.utils.SecurityUtils;
import com.warm.flow.core.domain.dto.FlowParams;
import com.warm.flow.core.domain.entity.FlowInstance;
import com.warm.flow.core.service.InsService;
import java.util.stream.Collectors;
import com.hh.system.api.domain.SysRole;
</#if>
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
<#if table.crud ||  table.sub>
import com.hh.mybatisflex.utils.PageUtils;
import com.mybatisflex.core.paginate.Page;
</#if>
import com.mybatisflex.core.query.QueryChain;
import org.springframework.stereotype.Component;
<#if table.sub || table.exportEnable == 'Y'>
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.Resource;
</#if>

import java.util.*;
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
import java.util.Map;
    </#if>
</#list>

import static ${packageName}.domain.table.${ClassName}TableDef.${tableName};
<#if table.sub>
import static ${packageName}.domain.table.${subClassName}TableDef.${subTableName};
</#if>

/**
 * ${functionName}Service业务层处理
 *
 * @author ${author}
 * @date ${datetime}
 */
@Component
public class ${ClassName}ServiceImpl extends BaseServiceImpl<${ClassName}Mapper, ${ClassName}> implements I${ClassName}Service {

<#if table.exportEnable == 'Y'>
    @Resource
    private InsService insService;
</#if>

<#if table.sub>
    @Resource
    private I${subClassName}Service ${subclassName}Service;

</#if>

    @Override
    public ${ClassName} selectById(${pkColumn.javaType} ${pkColumn.javaField}) {
        <#if table.sub>
        ${ClassName} ${className} = getMapper().selectOneById(${pkColumn.javaField});
        List<${subClassName}> subDoList = ${subclassName}Service.list(${subTableName}.${subTableFkName}.eq(testMater.get${pkColumn.capJavaField}()));
        ${className}.set${subClassName}List(subDoList);
        return ${className};
        <#else>
        return getMapper().selectOneById(${pkColumn.javaField});
        </#if>

    }

<#if table.crud || table.sub>
    @Override
    public TableDataInfo<${ClassName}> selectPage(PageDomain pageDomain, ${ClassName} ${className}) {
        Page<${ClassName}> page = buildQuery(${className}).page(new Page<>(pageDomain.getPageNum(), pageDomain.getPageSize()));
        if (CollUtil.isEmpty(page.getRecords())) {
            page.setRecords(Collections.emptyList());
        }
        return PageUtils.build(page);
    }
</#if>

    @Override
    public List<${ClassName}> selectList(${ClassName} ${className}) {
        return buildQuery(${className}).list();
    }

    public QueryChain<${ClassName}> buildQuery(${ClassName} ${className}) {
<#list columns as column>
    <#if  column.queryType == "BETWEEN">
        Map<String, Object> params = ${className}.getParams();
        <#break/>
    </#if>
</#list>
        return this.queryChain()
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
        <#if  queryType != "BETWEEN">
                .${connection}(${tableName}.${column.columnName}.${util.queryWay(queryType)}(${className}.get${AttrName}()))<#if queryNum == endNum>;</#if>
        <#else>
                .${connection}(${tableName}.${column.columnName}.between(params.get("begin${AttrName}"), params.get("end${AttrName}"))
                        .when(!ObjectUtil.hasNull(params.get("begin${AttrName}"), params.get("end${AttrName}"))))<#if queryNum == endNum>;</#if>
        </#if>
        <#if connection == 'where'>
            <#assign  connection = 'and'>
        </#if>
    </#if>
</#list>
    }

<#if table.sub || table.exportEnable == 'Y'>
    @Transactional(rollbackFor = Exception.class)
</#if>
    @Override
    public boolean insert(${ClassName} ${className}) {
<#list columns  as column>
</#list>
<#if table.sub>
        int rows = getMapper().insertSelective(${className});
        insert${subClassName}(${className});
        return rows > 0;
<#else>
    <#if table.exportEnable == 'Y'>
        Long id = IdUtils.snowflakeId();
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().flowCode("${tableName}")
        .createBy(user.getUser().getUserId().toString())
        .nickName(user.getUser().getNickName())
        .tenantId(SecurityUtils.getLoginUser().getDeptId());
        FlowInstance instance = insService.start(String.valueOf(id), flowParams);
        ${className}.setId(id);
        ${className}.setInstanceId(instance.getId());
        ${className}.setNodeCode(instance.getNodeCode());
        ${className}.setNodeName(instance.getNodeName());
        ${className}.setFlowStatus(instance.getFlowStatus());
        return save(${className});
    <#else>
        return getMapper().insertSelective(${className}) > 0;
    </#if>
</#if>
    }

<#if table.sub>
    @Transactional(rollbackFor = Exception.class)
</#if>
    @Override
    public boolean update(${ClassName} ${className}) {
<#list columns as column>
</#list>
<#if table.sub>
        ${subclassName}Service.remove(${subTableName}.${subTableFkName}.eq(${className}.get${pkColumn.capJavaField}()));
        insert${subClassName}(${className});
</#if>
        return getMapper().update(${className}) > 0;
    }

<#if table.sub || table.exportEnable == 'Y'>
    @Transactional(rollbackFor = Exception.class)
</#if>
    @Override
    public boolean deleteByIds(${pkColumn.javaType}[] ${pkColumn.javaField}s) {
<#if table.sub>
        List<${pkColumn.javaType}> ${pkColumn.javaField}List = Arrays.asList(${pkColumn.javaField}s);
        ${subclassName}Service.remove(${subTableName}.${subTableFkName}.in(${pkColumn.javaField}List));
        return getMapper().deleteBatchByIds(${pkColumn.javaField}List) > 0;
<#else>
    <#if table.exportEnable == 'Y'>
        List<${ClassName}> ${className}List = listByIds(Arrays.asList(ids));
        if (removeByIds(Arrays.asList(ids))) {
            List<Long> instanceIds = ${className}List.stream().map(${ClassName}::getInstanceId).collect(Collectors.toList());
            return insService.remove(instanceIds);
        }
        return false;
     <#else>
        return getMapper().deleteBatchByIds(Arrays.asList(${pkColumn.javaField}s)) > 0;
    </#if>
</#if>
    }
<#if table.sub>

<#if table.exportEnable == 'Y'>
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean submit(Long id) {
        ${ClassName} testLeave = getById(id);
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .skipType(SkipType.PASS.getKey());
        List<SysRole> roles = user.getUser().getRoles();
        if (Objects.nonNull(roles)) {
            List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
            flowParams.permissionFlag(roleList);
        }
        FlowInstance instance = insService.skipByInsId(testLeave.getInstanceId(), flowParams);
        ${className}.setNodeCode(instance.getNodeCode());
        ${className}.setNodeName(instance.getNodeName());
        ${className}.setFlowStatus(instance.getFlowStatus());
        return updateById(${className});
    }
	
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean handle(${ClassName} ${className}, Long taskId, String skipType, String message) {
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .skipType(skipType)
                .message(message);
        List<SysRole> roles = user.getUser().getRoles();
        if (Objects.nonNull(roles)) {
            List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
            flowParams.permissionFlag(roleList);
        }

        FlowInstance instance = insService.skip(taskId, flowParams);
        ${className}.setNodeCode(instance.getNodeCode());
        ${className}.setNodeName(instance.getNodeName());
        ${className}.setFlowStatus(instance.getFlowStatus());
        updateById(${className});
        return true;
    }
</#if>
	
    private void insert${subClassName}(${ClassName} ${className}) {
        List<${subClassName}> subList = ${className}.get${subClassName}List();
        ${pkColumn.javaType} ${pkColumn.javaField} = ${className}.get${pkColumn.capJavaField}();
        if (CollUtil.isNotEmpty(subList)) {
            subList.forEach(sub -> sub.set${subTableFkClassName}(${pkColumn.javaField}));
            ${subclassName}Service.saveBatch(subList);
        }
    }
</#if>
}
