package com.hh.flow.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.hh.log.annotaion.Log;
import com.hh.mybatis.controller.BaseController;
import com.hh.mybatis.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.flow.domain.FlowFlowable;
import com.hh.flow.service.IFlowFlowableService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 动态流程Controller
 *
 * @author hh
 * @date 2023-03-29
 */
@RestController
@RequestMapping("/flow/flowable")
public class FlowFlowableController extends BaseController<FlowFlowable>
{
    @Resource
    private IFlowFlowableService flowFlowableService;

    @Override
    public IFlowFlowableService getBaseService()
    {
        return flowFlowableService;
    }

    /**
     * 分页查询动态流程列表
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowFlowable> list(FlowFlowable flowFlowable)
    {
        return basePage(flowFlowable);
    }

    /**
     * 导出动态流程列表
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:export')")
    @Log(title = "动态流程", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FlowFlowable flowFlowable)
    {
        baseExport(response, flowFlowable, "动态流程数据");
    }

    /**
     * 获取动态流程详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:query')")
    @GetMapping(value = "/{id}")
    public R<FlowFlowable> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增动态流程
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:add')")
    @Log(title = "动态流程", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowFlowable flowFlowable)
    {
        return baseAdd(flowFlowable);
    }

    /**
     * 修改动态流程
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:edit')")
    @Log(title = "动态流程", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowFlowable flowFlowable)
    {
        return baseEit(flowFlowable);
    }

    /**
     * 删除动态流程
     */
    @PreAuthorize("@ss.hasPermi('flow:flowable:remove')")
    @Log(title = "动态流程", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
