package com.hh.test.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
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
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.mybatisflex.controller.BaseController;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;
import com.hh.common.core.page.TableDataInfo;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;

/**
 * 常规演示Controller
 *
 * @author hh
 * @date 2023-05-04
 */
@Api(value = "常规演示控制器", tags = {"常规演示管理"})
@Validated
@RestController
@RequestMapping("/test/common")
public class TestCommonController extends BaseController<TestCommon>
{
    @Resource
    private ITestCommonService testCommonService;

    @Override
    public ITestCommonService getBaseService()
    {
        return testCommonService;
    }

    /**
     * 分页查询常规演示列表
     */
    @ApiOperation("分页查询常规演示列表")
    @PreAuthorize("@ss.hasPermi('test:common:list')")
    @GetMapping("/list")
    public TableDataInfo<TestCommon> list(PageDomain pageDomain, TestCommon testCommon)
    {
        return basePage(pageDomain, testCommon);
    }

    /**
     * 导出常规演示列表
     */
    @ApiOperation("导出常规演示列表")
    @PreAuthorize("@ss.hasPermi('test:common:export')")
    @Log(title = "常规演示", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestCommon testCommon)
    {
        try {
            List<TestCommon> list = testCommonService.selectList(testCommon);
            ExcelUtil<TestCommon> util = new ExcelUtil<>(TestCommon.class);
            util.exportExcel(response, list, "常规演示数据");
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.export");
            logger.error(msg, e);
            throw new ServiceException(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 获取常规演示详细信息
     */
    @ApiOperation("获取常规演示详细信息")
    @PreAuthorize("@ss.hasPermi('test:common:query')")
    @GetMapping(value = "/{id}")
    public R<TestCommon> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增常规演示
     */
    @ApiOperation("新增常规演示")
    @PreAuthorize("@ss.hasPermi('test:common:add')")
    @Log(title = "常规演示", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestCommon testCommon)
    {
        return baseAdd(testCommon);
    }

    /**
     * 修改常规演示
     */
    @ApiOperation("修改常规演示")
    @PreAuthorize("@ss.hasPermi('test:common:edit')")
    @Log(title = "常规演示", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestCommon testCommon)
    {
        return baseEdit(testCommon);
    }

    /**
     * 删除常规演示
     */
    @ApiOperation("删除常规演示")
    @PreAuthorize("@ss.hasPermi('test:common:remove')")
    @Log(title = "常规演示", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
