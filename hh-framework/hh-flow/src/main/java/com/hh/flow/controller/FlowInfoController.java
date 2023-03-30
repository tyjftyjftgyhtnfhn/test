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
import com.hh.flow.domain.FlowInfo;
import com.hh.flow.service.IFlowInfoService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 流程Controller
 *
 * @author hh
 * @date 2023-03-29
 */
@RestController
@RequestMapping("/flow/info")
public class FlowInfoController extends BaseController<FlowInfo>
{
    @Resource
    private IFlowInfoService flowInfoService;

    @Override
    public IFlowInfoService getBaseService()
    {
        return flowInfoService;
    }

    /**
     * 分页查询流程列表
     */
    @PreAuthorize("@ss.hasPermi('flow:info:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowInfo> list(FlowInfo flowInfo)
    {
        return basePage(flowInfo);
    }

    /**
     * 导出流程列表
     */
    @PreAuthorize("@ss.hasPermi('flow:info:export')")
    @Log(title = "流程", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FlowInfo flowInfo)
    {
        baseExport(response, flowInfo, "流程数据");
    }

    /**
     * 获取流程详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:info:query')")
    @GetMapping(value = "/{id}")
    public R<FlowInfo> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增流程
     */
    @PreAuthorize("@ss.hasPermi('flow:info:add')")
    @Log(title = "流程", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowInfo flowInfo)
    {
        return baseAdd(flowInfo);
    }

    /**
     * 修改流程
     */
    @PreAuthorize("@ss.hasPermi('flow:info:edit')")
    @Log(title = "流程", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowInfo flowInfo)
    {
        return baseEit(flowInfo);
    }

    /**
     * 删除流程
     */
    @PreAuthorize("@ss.hasPermi('flow:info:remove')")
    @Log(title = "流程", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
