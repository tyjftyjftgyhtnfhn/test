package com.hh.system.controller.system;

import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.mybatis.domain.QueryParam;
import com.hh.system.api.domain.SysTenant;
import com.hh.system.service.ISysTenantService;
import com.hh.tenant.helper.TenantHelper;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.util.List;

/**
 * 租户Controller
 *
 * @author hh
 * @date 2023-10-27
 */
@Validated
@RestController
@RequestMapping("/system/tenant")
public class SysTenantController extends BaseController<SysTenant>
{
    @Resource
    private ISysTenantService tenantService;

    /**
     * 分页查询租户列表
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:list')")
    @GetMapping("/list")
    public TableDataInfo<SysTenant> list(QueryParam queryParam, SysTenant sysTenant) {
        return tenantService.selectPage(queryParam, sysTenant);
    }

    /**
     * 导出租户列表
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:export')")
    @Log(title = "租户", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysTenant sysTenant) {
        List<SysTenant> list = tenantService.selectList(sysTenant);
        ExcelUtil<SysTenant> util = new ExcelUtil<>(SysTenant.class);
        util.exportExcel(response, list, "租户数据");
    }

    /**
     * 获取租户详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:query')")
    @GetMapping(value = "/{id}")
    public R<SysTenant> getInfo(@PathVariable("id") Long id) {
        return R.ok(tenantService.selectById(id));
    }

    /**
     * 新增租户
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:add')")
    @Log(title = "租户", businessType = BusinessType.INSERT)
    @PostMapping
    public R<Void> add(@Validated @RequestBody SysTenant sysTenant) {
        if (!tenantService.checkCompanyNameUnique(sysTenant)) {
            return R.fail("新增租户'" + sysTenant.getCompanyName() + "'失败，企业名称已存在");
        }
        return toR(TenantHelper.ignore(() -> tenantService.insert(sysTenant)));
    }

    /**
     * 修改租户
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:edit')")
    @Log(title = "租户", businessType = BusinessType.UPDATE)
    @PutMapping
    public R<Void> edit(@Validated @RequestBody SysTenant sysTenant) {
        tenantService.checkTenantAllowed(sysTenant.getTenantId());
        if (!tenantService.checkCompanyNameUnique(sysTenant)) {
            return R.fail("修改租户'" + sysTenant.getCompanyName() + "'失败，公司名称已存在");
        }
        return toR(tenantService.update(sysTenant));
    }

    /**
     * 删除租户
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:remove')")
    @Log(title = "租户", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toR(tenantService.deleteByIds(ids));
    }

    /**
     * 修改租户状态
     */
    @PreAuthorize("@ss.hasPermi('system:tenantPackage:remove')")
    @Log(title = "租户套餐", businessType = BusinessType.DELETE)
    @PutMapping("changeStatus")
    public R<Void> changeStatus(@RequestBody SysTenant sysTenant) {
        tenantService.checkTenantAllowed(sysTenant.getTenantId());
        return toR(tenantService.updateById(sysTenant));
    }

    /**
     * 动态切换租户
     *
     * @param tenantId 租户ID
     */
    @PreAuthorize("@ss.hasRole('admin')")
    @GetMapping("/dynamic/{tenantId}")
    public R<Void> dynamicTenant(@NotBlank(message = "租户ID不能为空") @PathVariable String tenantId) {
        TenantHelper.setDynamic(tenantId);
        return R.ok();
    }

    /**
     * 清除动态租户
     */
    @PreAuthorize("@ss.hasRole('admin')")
    @GetMapping("/dynamic/clear")
    public R<Void> dynamicClear() {
        TenantHelper.clearDynamic();
        return R.ok();
    }

    /**
     * 同步租户套餐
     *
     * @param tenantId  租户id
     * @param packageId 套餐id
     */
    @PreAuthorize("@ss.hasPermi('system:tenant:edit')")
    @Log(title = "租户", businessType = BusinessType.UPDATE)
    @GetMapping("/syncTenantPackage")
    public R<Void> syncTenantPackage(@NotBlank(message = "租户ID不能为空") String tenantId,
                                     @NotNull(message = "套餐ID不能为空") Long packageId) {
        return toR(TenantHelper.ignore(() -> tenantService.syncTenantPackage(tenantId, packageId)));
    }

}
