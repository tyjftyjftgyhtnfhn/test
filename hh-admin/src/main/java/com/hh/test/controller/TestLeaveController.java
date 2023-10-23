package com.hh.test.controller;

import com.hh.common.core.domain.R;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.page.TableDataInfo;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.mybatisflex.controller.BaseController;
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
 * @date 2023-04-07
 */
@RestController
@RequestMapping("/test/leave")
public class TestLeaveController extends BaseController<TestLeave> {
    @Resource
    private ITestLeaveService testLeaveService;

    /**
     * 分页查询OA 请假申请列表
     */
    @PreAuthorize("@ss.hasPermi('test:leave:list')")
    @GetMapping("/list")
    public TableDataInfo<TestLeave> list(PageDomain pageDomain, TestLeave testLeave) {
        return testLeaveService.selectPage(pageDomain, testLeave);
    }

    /**
     * 导出OA 请假申请列表
     */
    @PreAuthorize("@ss.hasPermi('test:leave:export')")
    @Log(title = "OA 请假申请", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestLeave testLeave) {
        List<TestLeave> list = testLeaveService.selectList(testLeave);
        ExcelUtil<TestLeave> util = new ExcelUtil<>(TestLeave.class);
        util.exportExcel(response, list, "OA 请假申请数据");
    }

    /**
     * 获取OA 请假申请详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:leave:query')")
    @GetMapping(value = "/{id}")
    public R<TestLeave> getInfo(@PathVariable("id") Long id) {
        return R.ok(testLeaveService.selectById(id));
    }

    /**
     * 新增OA 请假申请
     */
    @Log(title = "OA 请假申请", businessType = BusinessType.INSERT)
    @PostMapping
    public R<Void> add(@RequestBody TestLeave testLeave) {
        return toR(testLeaveService.insert(testLeave));
    }

    /**
     * 修改OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:edit')")
    @Log(title = "OA 请假申请", businessType = BusinessType.UPDATE)
    @PutMapping
    public R<Void> edit(@RequestBody TestLeave testLeave) {
        return toR(testLeaveService.update(testLeave));
    }

    /**
     * 删除OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:remove')")
    @Log(title = "OA 请假申请", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toR(testLeaveService.deleteByIds(ids));
    }

    /**
     * 提交审批
     */
    @PreAuthorize("@ss.hasPermi('test:leave:submit')")
    @Log(title = "OA 请假申请", businessType = BusinessType.OTHER)
    @GetMapping(value = "/submit/{id}")
    public R<Void> submit(@PathVariable("id") Long id) {
        return toR(testLeaveService.submit(id));
    }

    /**
     * 办理
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:handle')")
    @Log(title = "流程实例", businessType = BusinessType.OTHER)
    @PostMapping("/handle")
    public R<Void> handle(@RequestBody TestLeave testLeave, Long taskId, String skipType, String message) {
        return toR(testLeaveService.handle(testLeave, taskId, skipType, message));
    }
}
