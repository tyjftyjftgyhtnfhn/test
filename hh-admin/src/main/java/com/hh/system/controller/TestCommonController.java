package com.hh.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.hh.common.annotation.Log;
import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.common.enums.BusinessType;
import com.hh.system.domain.TestCommon;
import com.hh.system.service.ITestCommonService;
import com.hh.common.utils.poi.ExcelUtil;
import com.hh.common.core.page.TableDataInfo;

/**
 * 常规演示Controller
 *
 * @author hh
 * @date 2023-03-23
 */
@RestController
@RequestMapping("/system/common")
public class TestCommonController extends BaseController<TestCommon>
{
    @Resource
    private ITestCommonService testCommonService;

    /**
     * 查询常规演示列表
     */
    @PreAuthorize("@ss.hasPermi('system:common:list')")
    @GetMapping("/list")
    public TableDataInfo<TestCommon> list(TestCommon testCommon)
    {
        startPage();
        List<TestCommon> list = testCommonService.selectList(testCommon);
        return getDataTable(list);
    }

    /**
     * 导出常规演示列表
     */
    @PreAuthorize("@ss.hasPermi('system:common:export')")
    @Log(title = "常规演示", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestCommon testCommon)
    {
        List<TestCommon> list = testCommonService.selectList(testCommon);
        ExcelUtil<TestCommon> util = new ExcelUtil<TestCommon>(TestCommon.class);
        util.exportExcel(response, list, "常规演示数据");
    }

    /**
     * 获取常规演示详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:common:query')")
    @GetMapping(value = "/{id}")
    public R<TestCommon> getInfo(@PathVariable("id") Long id)
    {
        return R.ok(testCommonService.selectById(id));
    }

    /**
     * 新增常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:add')")
    @Log(title = "常规演示", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestCommon testCommon)
    {
        return toR(testCommonService.insert(testCommon));
    }

    /**
     * 修改常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:edit')")
    @Log(title = "常规演示", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestCommon testCommon)
    {
        return toR(testCommonService.update(testCommon));
    }

    /**
     * 删除常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:remove')")
    @Log(title = "常规演示", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return toR(testCommonService.deleteByIds(ids));
    }
}
