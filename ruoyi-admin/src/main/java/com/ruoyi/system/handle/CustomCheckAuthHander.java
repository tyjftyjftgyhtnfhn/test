package com.ruoyi.system.handle;

import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.SecurityUtils;
import org.dromara.warm.flow.core.FlowFactory;
import org.dromara.warm.flow.core.constant.ExceptionCons;
import org.dromara.warm.flow.core.entity.Instance;
import org.dromara.warm.flow.core.entity.Task;
import org.dromara.warm.flow.core.handler.CheckAuthHander;
import org.dromara.warm.flow.core.utils.AssertUtil;
import org.dromara.warm.flow.core.utils.StreamUtils;
import org.dromara.warm.flow.orm.entity.FlowTask;
import org.dromara.warm.flow.orm.entity.FlowUser;

import java.util.Arrays;
import java.util.List;

/**
 * 权限校验器（可通过配置文件注入，也可用@Bean/@Component方式）
 *
 * @author shadow
 */
public class CustomCheckAuthHander implements CheckAuthHander {

    /**
     * 审批流程id 或 审批任务id 必须传一个
     *
     * @param instanceId     审批流程id
     * @param taskId         审批任务id
     * @param permissionList 当前登录用户权限集合
     */
    @Override
    public boolean checkAuth(Long instanceId, Long taskId, String... permissionList) {
        AssertUtil.isTrue(instanceId == null && taskId == null, ExceptionCons.TASKID_INSTANCEID_NULL);
        if (instanceId != null) {
            Instance instance = FlowFactory.insService().getById(instanceId);
            AssertUtil.isNull(instance, ExceptionCons.NOT_FOUNT_INSTANCE);
        }
        if (permissionList == null) {
            String[] array = FlowFactory.checkAuthHander().currentUserPermissions(null).toArray(new String[0]);
            AssertUtil.isTrue(array.length < 1, ExceptionCons.NOT_AUTHORITY);
            permissionList = array;
        }
        FlowTask flowTask = new FlowTask();
        flowTask.setInstanceId(instanceId);
        flowTask.setId(taskId);
        List<Task> taskList = FlowFactory.taskService().list(flowTask);
        AssertUtil.isEmpty(taskList, ExceptionCons.NOT_FOUND_FLOW_TASK);
        return Arrays.stream(permissionList)
                .anyMatch(permission -> taskList.stream()
                        .anyMatch(task -> {
                            FlowUser flowUser = new FlowUser();
                            flowUser.setAssociated(task.getId());
                            flowUser.setProcessedBy(permission);
                            return FlowFactory.userService().selectCount(flowUser) > 0;
                        })
                );
    }


    /**
     * 获取当前操作用户所有权限
     * 角色和部门记得加前缀 role: dept:
     */
    @Override
    public <T> List<String> currentUserPermissions(T entity) {
        return permissionList(SecurityUtils.getLoginUser().getUser());
    }

    /**
     * 获取权限
     * 若部门有多个，和角色一样处理
     *
     * @param sysUser 登陆用户
     * @return 权限列表
     */
    private List<String> permissionList(SysUser sysUser) {
        List<SysRole> roles = sysUser.getRoles();
        List<String> permissionList = StreamUtils.toList(roles, role -> "role:" + role.getRoleId());
        if (sysUser.getUserId() != null) {
            permissionList.add(String.valueOf(sysUser.getUserId()));
        }
        if (sysUser.getDeptId() != null) {
            permissionList.add("dept:" + sysUser.getDeptId());
        }
        return permissionList;
    }
}
