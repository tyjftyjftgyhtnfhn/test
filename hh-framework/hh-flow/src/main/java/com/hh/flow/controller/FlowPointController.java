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
import com.hh.flow.domain.FlowPoint;
import com.hh.flow.service.IFlowPointService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 流程节点Controller
 *
 * @author hh
 * @date 2023-03-29
 */
@RestController
@RequestMapping("/flow/point")
public class FlowPointController extends BaseController<FlowPoint>
{
    @Resource
    private IFlowPointService flowPointService;

    @Override
    public IFlowPointService getBaseService()
    {
        return flowPointService;
    }

    /**
     * 分页查询流程节点列表
     */
    @PreAuthorize("@ss.hasPermi('flow:point:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowPoint> list(FlowPoint flowPoint)
    {
        return basePage(flowPoint);
    }

    /**
     * 导出流程节点列表
     */
    @PreAuthorize("@ss.hasPermi('flow:point:export')")
    @Log(title = "流程节点", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FlowPoint flowPoint)
    {
        baseExport(response, flowPoint, "流程节点数据");
    }

    /**
     * 获取流程节点详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:point:query')")
    @GetMapping(value = "/{ID}")
    public R<FlowPoint> getInfo(@PathVariable("ID") Long ID)
    {
        return getBaseInfo(ID);
    }

    /**
     * 新增流程节点
     */
    @PreAuthorize("@ss.hasPermi('flow:point:add')")
    @Log(title = "流程节点", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowPoint flowPoint)
    {
        return baseAdd(flowPoint);
    }

    /**
     * 修改流程节点
     */
    @PreAuthorize("@ss.hasPermi('flow:point:edit')")
    @Log(title = "流程节点", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowPoint flowPoint)
    {
        return baseEit(flowPoint);
    }

    /**
     * 删除流程节点
     */
    @PreAuthorize("@ss.hasPermi('flow:point:remove')")
    @Log(title = "流程节点", businessType = BusinessType.DELETE)
	@DeleteMapping("/{IDs}")
    public R remove(@PathVariable List<Long> IDs)
    {
        return baserRemove(IDs);
    }
}
