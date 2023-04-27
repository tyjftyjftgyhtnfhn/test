package com.hh.test.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import org.springframework.security.access.prepost.PreAuthorize;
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
import com.hh.mybatis.controller.BaseController;
import com.hh.mybatis.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.test.domain.TestLeave;
import com.hh.test.service.ITestLeaveService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * OA 请假申请Controller
 *
 * @author hh
 * @date 2023-04-07
 */
@RestController
@RequestMapping("/test/leave")
public class TestLeaveController extends BaseController<TestLeave, Long>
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
        testLeave.setFlowStatus(0);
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

    /**
     * 提交审批
     */
    @PreAuthorize("@ss.hasPermi('test:leave:approve')")
    @Log(title = "OA 请假申请", businessType = BusinessType.OTHER)
    @GetMapping(value = "/approve/{id}")
    public R approve(@PathVariable("id") Long id)
    {
        try {
            testLeaveService.approve(id);
            return R.ok();
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.approve");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }
}
