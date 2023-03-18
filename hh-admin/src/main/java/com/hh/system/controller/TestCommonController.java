package com.hh.system.controller;

import com.hh.common.annotation.Log;
import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.common.enums.BusinessType;
import com.hh.common.utils.poi.ExcelUtil;
import com.hh.system.domain.TestCommon;
import com.hh.system.service.ITestCommonService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 常规演示Controller
 *
 * @author hh
 * @date 2023-03-17
 */
@Api("常规演示Controller")
@RestController
@RequestMapping("/system/common")
public class TestCommonController extends BaseController
{
    @Autowired
    private ITestCommonService testCommonService;

    /**
     * 查询常规演示列表
     */
    @ApiOperation("查询常规演示列表")
    @PreAuthorize("@ss.hasPermi('system:common:list')")
    @GetMapping("/list")
    public TableDataInfo<TestCommon> list(TestCommon testCommon)
    {
        startPage();
        List<TestCommon> list = testCommonService.selectTestCommonList(testCommon);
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
        List<TestCommon> list = testCommonService.selectTestCommonList(testCommon);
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
        return R.ok(testCommonService.selectTestCommonById(id));
    }

    /**
     * 新增常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:add')")
    @Log(title = "常规演示", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestCommon testCommon)
    {
        int a  = 1;
        return toR(testCommonService.insertTestCommon(testCommon));
    }

    /**
     * 修改常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:edit')")
    @Log(title = "常规演示", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestCommon testCommon)
    {
        return toR(testCommonService.updateTestCommon(testCommon));
    }

    /**
     * 删除常规演示
     */
    @PreAuthorize("@ss.hasPermi('system:common:remove')")
    @Log(title = "常规演示", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R remove(@PathVariable Long[] ids)
    {
        return toR(testCommonService.deleteTestCommonByIds(ids));
    }
}
