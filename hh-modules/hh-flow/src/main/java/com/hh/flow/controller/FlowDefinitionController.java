package com.hh.flow.controller;

import java.util.List;
import javax.annotation.Resource;

import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.flow.domain.FlowNode;
import com.hh.flow.service.IFlowNodeService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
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
@Api(value = "流程定义控制器", tags = {"流程定义管理"})
@RestController
@RequestMapping("/flow/definition")
public class FlowDefinitionController extends BaseController<FlowDefinition>
{
    @Resource
    private IFlowDefinitionService flowDefinitionService;

    @Resource
    private IFlowNodeService nodeService;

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
     * 获取流程定义详细信息
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:query')")
    @GetMapping(value = "/getNodeList/{definitionId}")
    public R<List<FlowNode>> getNodeList(@PathVariable("definitionId") Long definitionId)
    {
        FlowNode flowNode = new FlowNode();
        flowNode.setDefinitionId(definitionId);
        return R.ok(nodeService.selectList(flowNode));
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
     * 保存流程结点
     */
    @PreAuthorize("@ss.hasPermi('flow:definition:saveNode')")
    @Log(title = "流程定义", businessType = BusinessType.INSERT)
    @PostMapping("/saveNode")
    public R saveNode(@RequestBody List<FlowNode> nodeList, Long definitionId)
    {
        try {
            flowDefinitionService.saveNode(nodeList, definitionId);
            return R.ok();
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.save");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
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
