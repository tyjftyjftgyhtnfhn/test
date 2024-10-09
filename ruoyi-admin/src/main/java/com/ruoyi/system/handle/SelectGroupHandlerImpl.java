package com.ruoyi.system.handle;

import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.service.ISysDeptService;
import com.ruoyi.system.service.ISysRoleService;
import com.ruoyi.system.service.ISysUserService;
import com.warm.flow.ui.entity.SelectGroup;
import com.warm.flow.ui.service.SelectGroupHandler;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Component
public class SelectGroupHandlerImpl implements SelectGroupHandler {
    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysRoleService roleService;

    @Autowired
    private ISysDeptService deptService;

    @Override
    public List<SelectGroup> getHandlerSelectGroup() {
        List<SysRole> roleList = roleService.selectRoleList(new SysRole());
        List<SysUser> userList = userService.selectUserList(new SysUser());
        List<SysDept> deptList = deptService.selectDeptList(new SysDept());

        List<SelectGroup> options = new ArrayList<>();
        // 流程发起人
        SelectGroup launchGroup = new SelectGroup().setLabel("我发起").setOptions(
                Collections.singletonList(new SelectGroup().setLabel("流程发起人").setValue("warmFlowInitiator")));
        options.add(launchGroup);

        // 角色
        if (StringUtils.isNotEmpty(userList)) {
            SelectGroup parentGroup = new SelectGroup().setLabel("角色").setOptions(new ArrayList<>());
            for (SysRole role : roleList) {
                SelectGroup sonGroup = new SelectGroup().setLabel(role.getRoleName())
                        .setValue("role:" + role.getRoleKey());
                parentGroup.getOptions().add(sonGroup);
            }
            options.add(parentGroup);
        }

        // 用户
        if (StringUtils.isNotEmpty(userList)) {
            SelectGroup parentGroup = new SelectGroup().setLabel("用户").setOptions(new ArrayList<>());
            for (SysUser user : userList) {
                SelectGroup sonGroup = new SelectGroup().setLabel(user.getUserName())
                        .setValue("user:" + user.getUserName());
                parentGroup.getOptions().add(sonGroup);
            }
            options.add(parentGroup);
        }

        // 部门
        if (StringUtils.isNotEmpty(deptList)) {
            SelectGroup parentGroup = new SelectGroup().setLabel("部门").setOptions(new ArrayList<>());
            for (SysDept dept : deptList) {
                SelectGroup sonGroup = new SelectGroup().setLabel(dept.getDeptName())
                        .setValue("dept:" + dept.getDeptId());
                parentGroup.getOptions().add(sonGroup);
            }
        }
        return options;
    }
}
