package com.ruoyi.flow.controller;

import com.alibaba.fastjson2.JSON;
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
import com.ruoyi.flow.vo.TestLeaveVo;
import com.ruoyi.system.service.ISysDeptService;
import com.ruoyi.system.service.ISysRoleService;
import com.ruoyi.system.service.ISysUserService;
import com.warm.flow.core.FlowFactory;
import com.warm.flow.core.constant.FlowCons;
import com.warm.flow.core.entity.*;
import com.warm.flow.core.enums.NodeType;
import com.warm.flow.core.enums.UserType;
import com.warm.flow.core.service.*;
import com.warm.flow.core.utils.StreamUtils;
import com.warm.flow.orm.entity.FlowHisTask;
import com.warm.flow.orm.entity.FlowTask;
import org.apache.commons.collections4.CollectionUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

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
    private UserService flowUserservice;

    @Resource
    private ExecuteService executeService;

    /**
     * 分页待办任务列表
     */
    @PreAuthorize("@ss.hasPermi('flow:execute:toDoPage')")
    @GetMapping("/toDoPage")
    public TableDataInfo toDoPage(FlowTask flowTask) {
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        List<String> permissionList = permissionList(String.valueOf(sysUser.getUserId()), "dept:" + sysUser.getDeptId(), sysUser);
        flowTask.setPermissionList(permissionList);
        startPage();
        List<FlowTaskVo> list = executeService.toDoPage(flowTask);
        List<Long> taskIds = StreamUtils.toList(list, FlowTaskVo::getId);
        List<User> userList = flowUserservice.getByAssociateds(taskIds);
        Map<Long, List<User>> map = StreamUtils.groupByKey(userList, User::getAssociated);
        for (FlowTaskVo taskVo : list) {
            if (StringUtils.isNotNull(taskVo)) {
                List<User> users = map.get(taskVo.getId());
                if (CollectionUtils.isNotEmpty(users)) {
                    for (User user : users) {
                        if (UserType.APPROVAL.getKey().equals(user.getType())) {
                            if (StringUtils.isEmpty(taskVo.getApprover())) {
                                taskVo.setApprover("");
                            }
                            String name = getName(user.getProcessedBy());
                            if (StringUtils.isNotEmpty(name)) taskVo.setApprover(taskVo.getApprover().concat(name).concat(";"));
                        } else if (UserType.TRANSFER.getKey().equals(user.getType())) {
                            if (StringUtils.isEmpty(taskVo.getTransferredBy())) {
                                taskVo.setTransferredBy("");
                            }
                            String name = getName(user.getProcessedBy());
                            if (StringUtils.isNotEmpty(name)) taskVo.setTransferredBy(taskVo.getTransferredBy().concat(name).concat(";"));
                        } else if (UserType.DEPUTE.getKey().equals(user.getType())) {
                            if (StringUtils.isEmpty(taskVo.getDelegate())) {
                                taskVo.setDelegate("");
                            }
                            String name = getName(user.getProcessedBy());
                            if (StringUtils.isNotEmpty(name)) taskVo.setDelegate(taskVo.getDelegate().concat(name).concat(";"));
                        }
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
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        List<String> permissionList = permissionList(String.valueOf(sysUser.getUserId()), "dept:" + sysUser.getDeptId(), sysUser);
        flowHisTask.setPermissionList(permissionList);
        List<FlowHisTaskVo> list = executeService.donePage(flowHisTask);
        // 将最新的业务详情添加至list
        addTestLeaveVo(list);
        Map<Long, String> userMap = StreamUtils.toMap(userService.selectUserList(new SysUser())
                , SysUser::getUserId, SysUser::getNickName);
        if (CollectionUtils.isNotEmpty(list)) {
            for (FlowHisTaskVo hisTaskVo : list) {
                if (StringUtils.isNotEmpty(hisTaskVo.getApprover())) {
                    hisTaskVo.setApprover(userMap.get(Long.valueOf(hisTaskVo.getApprover())));
                }
                if (StringUtils.isNotEmpty(hisTaskVo.getCollaborator())) {
                    hisTaskVo.setCollaborator(userMap.get(Long.valueOf(hisTaskVo.getCollaborator())));
                }
            }
        }
        return getDataTable(list);
    }

    private void addTestLeaveVo(List<FlowHisTaskVo> list) {
        list.stream()
                .filter(taskVo -> taskVo.getExt() != null && !taskVo.getExt().isEmpty())
                .forEach(taskVo -> {
                    TestLeaveVo testLeaveVo = JSON.parseObject(taskVo.getExt(), TestLeaveVo.class);
                    taskVo.setTestLeaveVo(testLeaveVo);
                });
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
    public R<List<FlowHisTaskVo>> doneList(@PathVariable("instanceId") Long instanceId) {
        List<HisTask> flowHisTasks = hisTaskService.orderById().desc().list(new FlowHisTask().setInstanceId(instanceId));
        Map<Long, String> userMap = StreamUtils.toMap(userService.selectUserList(new SysUser())
                , SysUser::getUserId, SysUser::getNickName);
        List<FlowHisTaskVo> flowHisTaskVos = new ArrayList<>();
        if (CollectionUtils.isNotEmpty(flowHisTasks)) {
            for (HisTask hisTask : flowHisTasks) {
                if (StringUtils.isNotEmpty(hisTask.getApprover())) {
                    hisTask.setApprover(userMap.get(Long.valueOf(hisTask.getApprover())));
                }
                if (StringUtils.isNotEmpty(hisTask.getCollaborator())) {
                    hisTask.setCollaborator(userMap.get(Long.valueOf(hisTask.getCollaborator())));
                }
                FlowHisTaskVo flowHisTaskVo = new FlowHisTaskVo();
                BeanUtils.copyProperties(hisTask, flowHisTaskVo);
                TestLeaveVo testLeaveVo = JSON.parseObject(hisTask.getExt(), TestLeaveVo.class);
                flowHisTaskVo.setTestLeaveVo(testLeaveVo);
                flowHisTaskVos.add(flowHisTaskVo);
            }
        }
        return R.ok(flowHisTaskVos);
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
     * @param taskId             任务id
     * @param assigneePermission 要转办用户
     * @return 是否成功
     */
    @GetMapping("/transfer/{taskId}/{assigneePermission}")
    @Transactional(rollbackFor = Exception.class)
    public R<Boolean> transfer(@PathVariable("taskId") Long taskId, @PathVariable("assigneePermission") String assigneePermission) {
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        String userId = String.valueOf(sysUser.getUserId());
        List<String> permissionList = permissionList(userId, "dept:" + sysUser.getDeptId(), sysUser);

        return R.ok(taskService.transfer(taskId
                , userId
                , permissionList
                , Collections.singletonList(assigneePermission)
                , "转办"));
    }

    /**
     * 加签
     *
     * @param taskId             任务id
     * @param assigneePermission 要加签用户
     * @return 是否成功
     */
    @GetMapping("/addSignature/{taskId}/{assigneePermission}")
    @Transactional(rollbackFor = Exception.class)
    public R<Boolean> addSignature(@PathVariable("taskId") Long taskId, @PathVariable("assigneePermission") String assigneePermission) {
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        String userId = String.valueOf(sysUser.getUserId());
        List<String> permissionList = permissionList(userId, "dept:" + sysUser.getDeptId(), sysUser);

        return R.ok(taskService.addSignature(taskId
                , userId
                , permissionList
                , Collections.singletonList(assigneePermission)
                , "加签"));
    }

    /**
     * 委派
     *
     * @param taskId             任务id
     * @param assigneePermission 要委派用户
     * @return 是否成功
     */
    @GetMapping("/depute/{taskId}/{assigneePermission}")
    @Transactional(rollbackFor = Exception.class)
    public R<Boolean> depute(@PathVariable("taskId") Long taskId, @PathVariable("assigneePermission") String assigneePermission) {
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        String userId = String.valueOf(sysUser.getUserId());
        List<String> permissionList = permissionList(userId, "dept:" + sysUser.getDeptId(), sysUser);

        return R.ok(taskService.depute(taskId
                , userId
                , permissionList
                , Collections.singletonList(assigneePermission)
                , "委派"));
    }

    /**
     * 获取权限
     *
     * @param userId  用户编号
     * @param deptId  部门编号
     * @param sysUser 登陆用户
     * @return 权限列表
     */
    private List<String> permissionList(String userId, String deptId, SysUser sysUser) {
        List<SysRole> roles = sysUser.getRoles();
        List<String> permissionList = StreamUtils.toList(roles, role -> "role:" + role.getRoleId());
        permissionList.add(userId);
        permissionList.add(deptId);
        logger.info("当前用户所有权限[{}]", permissionList);
        return permissionList;
    }

    /**
     * 减签
     *
     * @param taskId             任务id
     * @param assigneePermission 要减签用户
     * @return 是否成功
     */
    @GetMapping("/reductionSignature/{taskId}/{assigneePermission}")
    @Transactional(rollbackFor = Exception.class)
    public R<Boolean> reductionSignature(@PathVariable("taskId") Long taskId, @PathVariable("assigneePermission") String assigneePermission) {
        SysUser sysUser = SecurityUtils.getLoginUser().getUser();
        String userId = String.valueOf(sysUser.getUserId());
        List<String> permissionList = permissionList(userId, "dept:" + sysUser.getDeptId(), sysUser);

        return R.ok(taskService.reductionSignature(taskId
                , userId
                , permissionList
                , Collections.singletonList(assigneePermission)
                , "减签"));
    }
}
