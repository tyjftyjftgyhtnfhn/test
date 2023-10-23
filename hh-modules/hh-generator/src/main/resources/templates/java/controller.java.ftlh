package ${packageName}.controller;

import java.util.List;
<#if table.exportEnable == 'Y'>
import javax.servlet.http.HttpServletResponse;
</#if>
import javax.annotation.Resource;

<#if table.exportEnable == 'Y'>
import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
</#if>
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
<#if table.exportEnable == 'Y'>
import com.hh.excel.poi.utils.ExcelUtil;
</#if>
import com.hh.log.annotaion.Log;
import com.hh.mybatisflex.controller.BaseController;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.domain.R;
import com.hh.log.enums.BusinessType;
import ${packageName}.domain.${ClassName};
import ${packageName}.service.I${ClassName}Service;
<#if table.crud || table.sub>
import com.hh.common.core.page.TableDataInfo;
<#elseif table.tree>
</#if>
<#if table.swaggerEnable == 'Y'>
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
</#if>

/**
 * ${functionName}Controller
 *
 * @author ${author}
 * @date ${datetime}
 */
<#if table.swaggerEnable == 'Y'>
@Api(value = "${functionName}控制器", tags = {"${functionName}管理"})
</#if>
@Validated
@RestController
@RequestMapping("/${moduleName}/${businessName}")
public class ${ClassName}Controller extends BaseController<${ClassName}>
{
    @Resource
    private I${ClassName}Service ${className}Service;

    /**
     * 分页查询${functionName}列表
     */
<#if table.swaggerEnable == 'Y'>
    @ApiOperation("分页查询${functionName}列表")
</#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:list')")
    @GetMapping("/list")
<#if table.crud || table.sub>
    public TableDataInfo<${ClassName}> list(PageDomain pageDomain, ${ClassName} ${className})
        return ${className}Service.selectPage(pageDomain, ${className});
    }
<#elseif table.tree>
    public R<List<${ClassName}>> list(${ClassName} ${className}) {
        return R.ok(${className}Service.selectList(${className}));
    }
</#if>

<#if table.exportEnable == 'Y'>
    /**
     * 导出${functionName}列表
     */
    <#if table.swaggerEnable == 'Y'>
    @ApiOperation("导出${functionName}列表")
    </#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:export')")
    @Log(title = "${functionName}", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ${ClassName} ${className}) {
        List<${ClassName}> list = ${className}Service.selectList(${className});
        ExcelUtil<${ClassName}> util = new ExcelUtil<>(${ClassName}.class);
        util.exportExcel(response, list, "${functionName}数据");
    }
</#if>

    /**
     * 获取${functionName}详细信息
     */
<#if table.swaggerEnable == 'Y'>
    @ApiOperation("获取${functionName}详细信息")
</#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:query')")
    @GetMapping(value = "/{${pkColumn.javaField}}")
    public R<${ClassName}> getInfo(@PathVariable("${pkColumn.javaField}") ${pkColumn.javaType} ${pkColumn.javaField}) {
        return R.ok(${className}Service.selectById(${pkColumn.javaField}));
    }

    /**
     * 新增${functionName}
     */
<#if table.swaggerEnable == 'Y'>
    @ApiOperation("新增${functionName}")
</#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:add')")
    @Log(title = "${functionName}", businessType = BusinessType.INSERT)
    @PostMapping
    public R<Void> add(@RequestBody ${ClassName} ${className}) {
        return toR(${className}Service.insert(${className}));
    }

    /**
     * 修改${functionName}
     */
<#if table.swaggerEnable == 'Y'>
    @ApiOperation("修改${functionName}")
</#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:edit')")
    @Log(title = "${functionName}", businessType = BusinessType.UPDATE)
    @PutMapping
    public R<Void> edit(@RequestBody ${ClassName} ${className}) {
        return toR(${className}Service.update(${className}));
    }

    /**
     * 删除${functionName}
     */
<#if table.swaggerEnable == 'Y'>
    @ApiOperation("删除${functionName}")
</#if>
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:remove')")
    @Log(title = "${functionName}", businessType = BusinessType.DELETE)
	@DeleteMapping("/{${pkColumn.javaField}s}")
    public R<Void> remove(@PathVariable Long[] ${pkColumn.javaField}s) {
        return toR(${className}Service.deleteByIds(${pkColumn.javaField}s));
    }
	
<#if table.flowEnable == 'Y'>	
    /**
     * 提交审批
     */
    @PreAuthorize("@ss.hasPermi('${permissionPrefix}:submit')")
    @Log(title = "${functionName}", businessType = BusinessType.OTHER)
    @GetMapping(value = "/submit/{id}")
    public R<Void> submit(@PathVariable("id") Long id) {
        return toR(${className}Service.submit(id));
    }

    /**
     * 办理
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:handle')")
    @Log(title = "流程实例", businessType = BusinessType.OTHER)
    @PostMapping("/handle")
    public R<Void> handle(@RequestBody ${ClassName} ${className}, Long taskId, String skipType, String message) {
        return toR(${className}Service.handle(testLeave, taskId, skipType, message));
    }
</#if>	

}
