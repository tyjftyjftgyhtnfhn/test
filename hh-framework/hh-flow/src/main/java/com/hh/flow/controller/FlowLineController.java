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
import com.hh.flow.domain.FlowLine;
import com.hh.flow.service.IFlowLineService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 结点跳转关联Controller
 *
 * @author hh
 * @date 2023-03-29
 */
@RestController
@RequestMapping("/flow/line")
public class FlowLineController extends BaseController<FlowLine>
{
    @Resource
    private IFlowLineService flowLineService;

    @Override
    public IFlowLineService getBaseService()
    {
        return flowLineService;
    }

    /**
     * 分页查询结点跳转关联列表
     */
    @PreAuthorize("@ss.hasPermi('flow:line:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowLine> list(FlowLine flowLine)
    {
        return basePage(flowLine);
    }

    /**
     * 导出结点跳转关联列表
     */
    @PreAuthorize("@ss.hasPermi('flow:line:export')")
    @Log(title = "结点跳转关联", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FlowLine flowLine)
    {
        baseExport(response, flowLine, "结点跳转关联数据");
    }

    /**
     * 获取结点跳转关联详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:line:query')")
    @GetMapping(value = "/{id}")
    public R<FlowLine> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增结点跳转关联
     */
    @PreAuthorize("@ss.hasPermi('flow:line:add')")
    @Log(title = "结点跳转关联", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowLine flowLine)
    {
        return baseAdd(flowLine);
    }

    /**
     * 修改结点跳转关联
     */
    @PreAuthorize("@ss.hasPermi('flow:line:edit')")
    @Log(title = "结点跳转关联", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowLine flowLine)
    {
        return baseEit(flowLine);
    }

    /**
     * 删除结点跳转关联
     */
    @PreAuthorize("@ss.hasPermi('flow:line:remove')")
    @Log(title = "结点跳转关联", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
