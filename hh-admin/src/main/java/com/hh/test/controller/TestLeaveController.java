package com.hh.test.controller;

import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.mybatis.controller.BaseController;
import com.hh.mybatis.domain.R;
import com.hh.mybatis.domain.TableDataInfo;
import com.hh.test.domain.TestLeave;
import com.hh.test.service.ITestLeaveService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * OA 请假申请Controller
 *
 * @author hh
 * @date 2023-04-02
 */
@RestController
@RequestMapping("/test/leave")
public class TestLeaveController extends BaseController<TestLeave>
{
    @Resource
    private ITestLeaveService testLeaveService;

    @Override
    public ITestLeaveService getBaseService()
    {
        return testLeaveService;
    }

    /**
     * 分页查询OA 请假申请列表
     */
    @PreAuthorize("@ss.hasPermi('test:leave:list')")
    @GetMapping("/list")
    public TableDataInfo<TestLeave> list(TestLeave testLeave)
    {
        return basePage(testLeave);
    }

    /**
     * 导出OA 请假申请列表
     */
    @PreAuthorize("@ss.hasPermi('test:leave:export')")
    @Log(title = "OA 请假申请", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestLeave testLeave)
    {
        List<TestLeave> list = testLeaveService.selectList(testLeave);
        ExcelUtil<TestLeave> util = new ExcelUtil<>(TestLeave.class);
        util.exportExcel(response, list, "OA 请假申请数据");
    }

    /**
     * 获取OA 请假申请详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:leave:query')")
    @GetMapping(value = "/{id}")
    public R<TestLeave> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:add')")
    @Log(title = "OA 请假申请", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestLeave testLeave)
    {
        return baseAdd(testLeave);
    }

    /**
     * 修改OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:edit')")
    @Log(title = "OA 请假申请", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestLeave testLeave)
    {
        return baseEit(testLeave);
    }

    /**
     * 删除OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:remove')")
    @Log(title = "OA 请假申请", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
