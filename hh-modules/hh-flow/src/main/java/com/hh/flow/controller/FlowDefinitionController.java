package com.hh.flow.controller;

import java.util.List;
import javax.annotation.Resource;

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
import com.hh.log.annotaion.Log;
import com.hh.mybatis.controller.BaseController;
import com.hh.mybatis.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.service.IFlowDefinitionService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 流程定义Controller
 *
 * @author hh
 * @date 2023-04-11
 */
@Validated
@RestController
@RequestMapping("/flow/definition")
public class FlowDefinitionController extends BaseController<FlowDefinition>
{
    @Resource
    private IFlowDefinitionService flowDefinitionService;

    @Override
    public IFlowDefinitionService getBaseService()
    {
        return flowDefinitionService;
    }

    /**
     * 分页查询流程定义列表
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowDefinition> list(FlowDefinition flowDefinition)
    {
        return basePage(flowDefinition);
    }


    /**
     * 获取流程定义详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:query')")
    @GetMapping(value = "/{id}")
    public R<FlowDefinition> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增流程定义
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:add')")
    @Log(title = "流程定义", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowDefinition flowDefinition)
    {
        return baseAdd(flowDefinition);
    }

    /**
     * 修改流程定义
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:edit')")
    @Log(title = "流程定义", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowDefinition flowDefinition)
    {
        return baseEit(flowDefinition);
    }

    /**
     * 删除流程定义
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:remove')")
    @Log(title = "流程定义", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
