package com.hh.flow.controller;

import cn.hutool.core.util.StrUtil;
import com.hh.common.constant.HttpStatus;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.flow.HisTaskAppService;
import com.hh.flow.InsAppService;
import com.hh.flow.domain.dto.PageResult;
import com.hh.flow.domain.entity.FlowHisTask;
import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.service.FlowExecuteService;
import com.hh.flow.utils.PageUtils;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.system.api.ISysUserService;
import com.hh.system.api.domain.SysUser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.List;

/**
 * 流程实例Controller
 *
 * @author hh
 * @date 2023-04-18
 */
@Validated
@RestController
@RequestMapping("/flow/execute")
public class FlowExecuteController
{
    protected final Logger logger = LoggerFactory.getLogger(this.getClass());

    @Resource
    private FlowExecuteService executeService;

    @Resource
    private InsAppService insAppService;

    @Resource
    private HisTaskAppService hisTaskAppService;

    @Resource
    private ISysUserService userService;

    /**
     * 分页代办任务列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:toDoPage')")
    @GetMapping("/toDoPage")
    public TableDataInfo<FlowInstance> toDoPage(FlowInstance flowInstance)
    {
        try {
            PageUtils.setStart(flowInstance);
            PageResult<FlowInstance> pageResult = insAppService.getService().toDoPage(flowInstance);
            List<FlowInstance> list = pageResult.getList();
            list.forEach(instance -> {
                if (StrUtil.isNotBlank(instance.getCreateBy())){
                    SysUser sysUser = userService.selectUserById(Long.valueOf(instance.getCreateBy()));
                    instance.setCreateBy(sysUser.getNickName());
                }
            });
            TableDataInfo rspData = new TableDataInfo();
            rspData.setCode(HttpStatus.SUCCESS);
            rspData.setMsg("查询成功");
            rspData.setRows(list);
            rspData.setTotal(pageResult.getTotal());
            return rspData;
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.page");
            logger.error(msg, e);
            return TableDataInfo.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 分页已办任务列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:donePage')")
    @GetMapping("/donePage")
    public TableDataInfo<FlowHisTask> donePage(FlowInstance flowInstance)
    {
        try {
            PageUtils.setStart(flowInstance);
            PageResult<FlowHisTask> pageResult = insAppService.getService().donePage(flowInstance);
            List<FlowHisTask> list = pageResult.getList();
            list.forEach(hisTask -> {
                if (StrUtil.isNotBlank(hisTask.getCreateBy())){
                    SysUser sysUser = userService.selectUserById(Long.valueOf(hisTask.getCreateBy()));
                    hisTask.setCreateBy(sysUser.getNickName());
                }
            });
            TableDataInfo rspData = new TableDataInfo();
            rspData.setCode(HttpStatus.SUCCESS);
            rspData.setMsg("查询成功");
            rspData.setRows(pageResult.getList());
            rspData.setTotal(pageResult.getTotal());
            return rspData;
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.page");
            logger.error(msg, e);
            return TableDataInfo.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 查询已办任务历史记录
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:doneList')")
    @GetMapping("/doneList/{instanceId}")
    public R<List<FlowHisTask>> doneList(@PathVariable("instanceId") Long instanceId)
    {
        FlowHisTask flowHisTask = new FlowHisTask();
        flowHisTask.setInstanceId(instanceId);
        try {
            List<FlowHisTask> flowHisTasks = hisTaskAppService.getService().selectList(flowHisTask);
            flowHisTasks.forEach(hisTask -> {
                if (StrUtil.isNotBlank(hisTask.getUserCode())){
                    SysUser sysUser = userService.selectUserById(Long.valueOf(hisTask.getUserCode()));
                    hisTask.setUserCode(sysUser.getNickName());
                }
            });
            return R.ok(flowHisTasks);
        } catch (Exception e) {
            String msg = "查询已办任务历史记录失败！";
            logger.error(msg, e);
            return R.fail(msg);
        }
    }

    /**
     * 办理
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:handle')")
    @Log(title = "流程实例", businessType = BusinessType.OTHER)
    @GetMapping("/handle")
    public R handle(Long id, String conditionValue, String message)
    {
        try {
            return R.ok(executeService.handle(id, conditionValue, message));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.handle");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }
}
