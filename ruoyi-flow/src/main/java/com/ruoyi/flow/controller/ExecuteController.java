package com.ruoyi.flow.controller;

import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.R;
import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.flow.service.ExecuteService;
import com.ruoyi.flow.vo.FlowHisTaskVo;
import com.ruoyi.flow.vo.FlowTaskVo;
import com.ruoyi.system.service.ISysDeptService;
import com.ruoyi.system.service.ISysRoleService;
import com.ruoyi.system.service.ISysUserService;
import com.warm.flow.core.FlowFactory;
import com.warm.flow.core.constant.FlowCons;
import com.warm.flow.core.entity.*;
import com.warm.flow.core.enums.CooperateType;
import com.warm.flow.core.enums.NodeType;
import com.warm.flow.core.enums.UserType;
import com.warm.flow.core.service.HisTaskService;
import com.warm.flow.core.service.InsService;
import com.warm.flow.core.service.NodeService;
import com.warm.flow.core.service.TaskService;
import com.warm.flow.core.utils.StreamUtils;
import com.warm.flow.orm.entity.FlowHisTask;
import com.warm.flow.orm.entity.FlowTask;
import org.apache.commons.collections4.CollectionUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 流程实例Controller
 *
 * @author hh
 * @date 2023-04-18
 */
@Validated
@RestController
@RequestMapping("/flow/execute")
public class ExecuteController extends BaseController {
    @Resource
    private ISysUserService userService;

    @Resource
    private ISysDeptService deptService;

    @Resource
    private ISysRoleService roleService;

    @Resource
    private HisTaskService hisTaskService;

    @Resource
    private TaskService taskService;

    @Resource
    private NodeService nodeService;

    @Resource
    private InsService insService;

    @Resource
    private ExecuteService executeService;

    /**
     * 分页待办任务列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:toDoPage')")
    @GetMapping("/toDoPage")
    public TableDataInfo toDoPage(FlowTask flowTask) {
        List<SysRole> roles = SecurityUtils.getLoginUser().getUser().getRoles();
        List<String> permissionList = roles.stream().map(role ->
                "role:" + role.getRoleId().toString()).collect(Collectors.toList());
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());
        permissionList.add(SecurityUtils.getLoginUser().getUser().getUserId().toString());
        flowTask.setPermissionList(permissionList);
        startPage();
        List<FlowTaskVo> list = executeService.toDoPage(flowTask);
        for (FlowTaskVo taskVo : list) {
            if (StringUtils.isNotNull(taskVo) && CollectionUtils.isNotEmpty(taskVo.getUserList())) {
                for (User user : taskVo.getUserList()) {
                    if (UserType.APPROVAL.getKey().equals(user.getType())) {
                        if (StringUtils.isEmpty(taskVo.getApprover())) {
                            taskVo.setApprover("");
                        }
                        String name = getName(user.getProcessedBy());
                        if (StringUtils.isNotEmpty(name)) taskVo.setApprover(taskVo.getApprover().concat(name).concat(";"));
                    } else if (UserType.ASSIGNEE.getKey().equals(user.getType())) {
                        if (StringUtils.isEmpty(taskVo.getTransferredBy())) {
                            taskVo.setTransferredBy("");
                        }
                        String name = getName(user.getProcessedBy());
                        if (StringUtils.isNotEmpty(name)) taskVo.setTransferredBy(taskVo.getTransferredBy().concat(name).concat(";"));
                    } else if (UserType.DEPUTE.getKey().equals(user.getType())) {
                        if (StringUtils.isEmpty(taskVo.getTransferredBy())) {
                            taskVo.setTransferredBy("");
                        }
                        String name = getName(user.getProcessedBy());
                        if (StringUtils.isNotEmpty(name)) taskVo.setTransferredBy(taskVo.getTransferredBy().concat(name).concat(";"));
                    }
                }
            }
        }
        return getDataTable(list);
    }

    /**
     * 分页已办任务列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:donePage')")
    @GetMapping("/donePage")
    public TableDataInfo donePage(FlowHisTask flowHisTask) {
        startPage();
        List<SysRole> roles = SecurityUtils.getLoginUser().getUser().getRoles();
        List<String> permissionList = roles.stream().map(role ->
                "role:" + role.getRoleId().toString()).collect(Collectors.toList());
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());
        permissionList.add(SecurityUtils.getLoginUser().getUser().getUserId().toString());
        flowHisTask.setPermissionList(permissionList);
        List<FlowHisTaskVo> list = executeService.donePage(flowHisTask);
        Map<Long, String> userMap = StreamUtils.toMap(userService.selectUserList(new SysUser())
                , SysUser::getUserId, SysUser::getNickName);
        if (CollectionUtils.isNotEmpty(list)) {
            for (FlowHisTaskVo hisTaskVo : list) {
                hisTaskVo.setApprover(userMap.get(Long.valueOf(hisTaskVo.getApprover())));
                if (CooperateType.OR_SIGN.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("审批");
                } else if (CooperateType.TRANSFER.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("转办");
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                } else if (CooperateType.DEPUTE.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("委派");
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                } else if (CooperateType.ADD_SIGNATURE.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("加减签");
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                } else if (CooperateType.COUNTERSIGN.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("会签");
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                } else if (CooperateType.VOTE.getKey().equals(hisTaskVo.getCooperateType())) {
                    hisTaskVo.setTypeName("票签");
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                }

            }
        }
        return getDataTable(list);
    }

    private String getName(String id) {
        Map<Long, String> userMap = StreamUtils.toMap(userService.selectUserList(new SysUser())
                , SysUser::getUserId, SysUser::getNickName);
        Map<Long, String> deptMap = StreamUtils.toMap(deptService.selectDeptList(new SysDept())
                , SysDept::getDeptId, SysDept::getDeptName);
        Map<Long, String> roleMap = StreamUtils.toMap(roleService.selectRoleAll()
                , SysRole::getRoleId, SysRole::getRoleName);
        if (StringUtils.isNotNull(id)) {
            if (id.contains("user:")) {
                String name = userMap.get(Long.valueOf(id.replace("user:", "")));
                if (StringUtils.isNotEmpty(name)) {
                    return "用户:" + name;
                }
            } else if (id.contains("dept:")) {
                String name = deptMap.get(Long.valueOf(id.replace("dept:", "")));
                if (StringUtils.isNotEmpty(name)) {
                    return "部门:" + name;
                }
            } else if (id.contains("role")) {
                String name = roleMap.get(Long.valueOf(id.replace("role:", "")));
                if (StringUtils.isNotEmpty(name)) {
                    return "角色:" + name;
                }
            } else {
                String name = userMap.get(Long.valueOf(id));
                if (StringUtils.isNotEmpty(name)) {
                    return "用户:" + name;
                }
            }
        }
        return "";
    }


    /**
     * 查询已办任务历史记录
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:doneList')")
    @GetMapping("/doneList/{instanceId}")
    public R<List<HisTask>> doneList(@PathVariable("instanceId") Long instanceId) {
        List<HisTask> flowHisTasks = hisTaskService.orderById().desc().list(new FlowHisTask().setInstanceId(instanceId));
        return R.ok(flowHisTasks);
    }

    /**
     * 根据taskId查询代表任务
     *
     * @param taskId
     * @return
     */
    @GetMapping("/getTaskById/{taskId}")
    public R<Task> getTaskById(@PathVariable("taskId") Long taskId) {
        return R.ok(taskService.getById(taskId));
    }

    /**
     * 查询跳转任意节点列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:doneList')")
    @GetMapping("/anyNodeList/{instanceId}/{nodeCode}")
    public R<List<Node>> anyNodeList(@PathVariable("instanceId") Long instanceId
            , @PathVariable("nodeCode") String nodeCode) {
        Instance instance = insService.getById(instanceId);
        Node node = nodeService.getOne(FlowFactory.newNode().setDefinitionId(instance.getDefinitionId()).setNodeCode(nodeCode));
        if (FlowCons.SKIP_ANY_N.equals(node.getSkipAnyNode())) {
            return R.ok();
        }
        List<Node> nodeList = nodeService.list(FlowFactory.newNode().setDefinitionId(instance.getDefinitionId()));
        nodeList = StreamUtils.filter(nodeList, n -> (NodeType.isBetween(n.getNodeType())
                || NodeType.isEnd(n.getNodeType())) && !nodeCode.equals(n.getNodeCode()));
        return R.ok(nodeList);
    }

    /**
     * 转办
     *
     * @param taskId
     * @param assigneePermission
     * @return
     */
    @GetMapping("/transfer/{taskId}/{assigneePermission}")
    @Transactional(rollbackFor = Exception.class)
    public R<Boolean> transfer(@PathVariable("taskId") Long taskId, @PathVariable("assigneePermission") String assigneePermission) {
        List<SysRole> roles = SecurityUtils.getLoginUser().getUser().getRoles();
        List<String> permissionList = roles.stream().map(role ->
                "role:" + role.getRoleId().toString()).collect(Collectors.toList());
        permissionList.add(SecurityUtils.getLoginUser().getUser().getUserId().toString());
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());

        return R.ok(taskService.transfer(taskId
                , SecurityUtils.getLoginUser().getUserId().toString()
                , permissionList
                , Collections.singletonList(assigneePermission)
                ,"转办"));
    }
}
