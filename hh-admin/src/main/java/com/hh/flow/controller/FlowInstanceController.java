package com.hh.flow.controller;

import com.hh.common.constant.HttpStatus;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.enums.FlowType;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.dto.FlowParams;
import com.hh.flow.dto.PageResult;
import com.hh.flow.facade.FlowManagerService;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.flow.utils.PageUtils;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * 流程实例Controller
 *
 * @author hh
 * @date 2023-04-18
 */
@Validated
@RestController
@RequestMapping("/flow/instance")
public class FlowInstanceController
{
    protected final Logger logger = LoggerFactory.getLogger(this.getClass());

    @Resource
    private IFlowInstanceService flowInstanceService;

    @Resource
    private FlowManagerService flowManagerService;

    /**
     * 分页查询流程实例列表
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:toDoPage')")
    @GetMapping("/toDoPage")
    public TableDataInfo<FlowInstance> toDoPage(FlowInstance flowInstance)
    {
        try {
            PageUtils.setStart(flowInstance);
            PageResult<FlowInstance> pageResult = flowInstanceService.toDoPage(flowInstance);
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
     * 分页查询流程实例列表
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:donePage')")
    @GetMapping("/donePage")
    public TableDataInfo<FlowInstance> donePage(FlowInstance flowInstance)
    {
        try {
            PageUtils.setStart(flowInstance);
            PageResult<FlowInstance> pageResult = flowInstanceService.donePage(flowInstance);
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
     * 办理
     */
    @PreAuthorize("@ss.hasPermi('flow:instance:handle')")
    @Log(title = "流程实例", businessType = BusinessType.OTHER)
    @GetMapping("/handle")
    public R handle(Long id, String conditionValue, String message)
    {
        try {
            LoginUser user = SecurityUtils.getLoginUser();
            FlowParams flowParams = FlowParams.build().flowCode(FlowType.leaveFlow.getKey())
                    .createBy(user.getUser().getUserId().toString())
                    .nickName(user.getUser().getNickName());
            List<SysRole> roles = user.getUser().getRoles();
            if (Objects.nonNull(roles)) {
                List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
                flowParams.setPermissionFlag(roleList);
            }
            return R.ok(flowManagerService.skipFlow(id, conditionValue, message, flowParams));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.handle");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }
}
