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
import com.hh.flow.domain.FlowRecord;
import com.hh.flow.service.IFlowRecordService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 流程记录Controller
 *
 * @author hh
 * @date 2023-03-29
 */
@RestController
@RequestMapping("/flow/record")
public class FlowRecordController extends BaseController<FlowRecord>
{
    @Resource
    private IFlowRecordService flowRecordService;

    @Override
    public IFlowRecordService getBaseService()
    {
        return flowRecordService;
    }

    /**
     * 分页查询流程记录列表
     */
    @PreAuthorize("@ss.hasPermi('flow:record:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowRecord> list(FlowRecord flowRecord)
    {
        return basePage(flowRecord);
    }

    /**
     * 导出流程记录列表
     */
    @PreAuthorize("@ss.hasPermi('flow:record:export')")
    @Log(title = "流程记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FlowRecord flowRecord)
    {
        baseExport(response, flowRecord, "流程记录数据");
    }

    /**
     * 获取流程记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:record:query')")
    @GetMapping(value = "/{id}")
    public R<FlowRecord> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增流程记录
     */
    @PreAuthorize("@ss.hasPermi('flow:record:add')")
    @Log(title = "流程记录", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowRecord flowRecord)
    {
        return baseAdd(flowRecord);
    }

    /**
     * 修改流程记录
     */
    @PreAuthorize("@ss.hasPermi('flow:record:edit')")
    @Log(title = "流程记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowRecord flowRecord)
    {
        return baseEit(flowRecord);
    }

    /**
     * 删除流程记录
     */
    @PreAuthorize("@ss.hasPermi('flow:record:remove')")
    @Log(title = "流程记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
