package com.hh.test.controller;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.mybatisflex.controller.BaseController;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.test.domain.TestLeave;
import com.hh.test.service.ITestLeaveService;
import org.apache.ibatis.annotations.Param;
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
    public TableDataInfo<TestLeave> list(PageDomain pageDomain, TestLeave testLeave)
    {
        return basePage(pageDomain, testLeave);
    }

    /**
     * 导出OA 请假申请列表
     */
    @PreAuthorize("@ss.hasPermi('test:leave:export')")
    @Log(title = "OA 请假申请", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestLeave testLeave)
    {
        try {
            List<TestLeave> list = testLeaveService.selectList(testLeave);
            ExcelUtil<TestLeave> util = new ExcelUtil<>(TestLeave.class);
            util.exportExcel(response, list, "OA 请假申请数据");
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.export");
            logger.error(msg, e);
            throw new ServiceException(ExceptionUtil.handleMsg(msg, e));
        }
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
        try {
            testLeaveService.startFlow(testLeave);
            return R.ok();
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.approve");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 修改OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:edit')")
    @Log(title = "OA 请假申请", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestLeave testLeave)
    {
        return baseEdit(testLeave);
    }

    /**
     * 删除OA 请假申请
     */
    @PreAuthorize("@ss.hasPermi('test:leave:remove')")
    @Log(title = "OA 请假申请", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        try {
            return toR(testLeaveService.deleteLeave(ids));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.delete");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 提交审批
     */
    @PreAuthorize("@ss.hasPermi('test:leave:submit')")
    @Log(title = "OA 请假申请", businessType = BusinessType.OTHER)
    @GetMapping(value = "/submit/{id}")
    public R submit(@PathVariable("id") Long id)
    {
        try {
            testLeaveService.submit(id);
            return R.ok();
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.approve");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 办理
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:handle')")
    @Log(title = "流程实例", businessType = BusinessType.OTHER)
    @PostMapping("/handle")
    public R handle(@RequestBody TestLeave testLeave, Long taskId, String skipType, String message)
    {
        try {
            return R.ok(testLeaveService.handle(testLeave, taskId, skipType, message));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.handle");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }
}
