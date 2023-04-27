package com.hh.flow.controller;

import java.util.List;
import javax.annotation.Resource;

import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import org.apache.poi.ss.formula.functions.T;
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
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.mybatis.domain.TableDataInfo;

/**
 * 流程实例Controller
 *
 * @author hh
 * @date 2023-04-18
 */
@Validated
@RestController
@RequestMapping("/flow/instance")
public class FlowInstanceController extends BaseController<FlowInstance, Long>
{
    @Resource
    private IFlowInstanceService flowInstanceService;

    @Override
    public IFlowInstanceService getBaseService()
    {
        return flowInstanceService;
    }

    /**
     * 分页查询流程实例列表
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:list')")
    @GetMapping("/list")
    public TableDataInfo<FlowInstance> list(FlowInstance flowInstance)
    {
        try {
            startPage();
            List<FlowInstance> list = flowInstanceService.getList(flowInstance);
            return getDataTable(list);
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.page");
            logger.error(msg, e);
            return TableDataInfo.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }


    /**
     * 获取流程实例详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:query')")
    @GetMapping(value = "/{id}")
    public R<FlowInstance> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增流程实例
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:add')")
    @Log(title = "流程实例", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody FlowInstance flowInstance)
    {
        return baseAdd(flowInstance);
    }

    /**
     * 修改流程实例
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:edit')")
    @Log(title = "流程实例", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody FlowInstance flowInstance)
    {
        return baseEit(flowInstance);
    }

    /**
     * 删除流程实例
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:remove')")
    @Log(title = "流程实例", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
