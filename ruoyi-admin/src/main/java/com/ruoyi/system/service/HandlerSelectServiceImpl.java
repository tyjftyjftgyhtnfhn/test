package com.ruoyi.system.service;

import com.github.pagehelper.PageInfo;
import com.ruoyi.common.constant.HttpStatus;
import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.StringUtils;
import com.warm.flow.core.dto.FlowPage;
import com.warm.flow.core.utils.MathUtil;
import com.warm.flow.core.utils.StreamUtils;
import com.warm.flow.ui.dto.HandlerQuery;
import com.warm.flow.ui.dto.Tree;
import com.warm.flow.ui.service.HandlerSelectService;
import com.warm.flow.ui.utils.TreeUtil;
import com.warm.flow.ui.vo.HandlerAuth;
import com.warm.flow.ui.vo.HandlerSelectVo;
import com.warm.flow.ui.vo.TreeSelection;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

import static com.ruoyi.common.utils.PageUtils.startPage;

@Component
public class HandlerSelectServiceImpl implements HandlerSelectService {
    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysRoleService roleService;

    @Autowired
    private ISysDeptService deptService;

    @Override
    public List<HandlerSelectVo> getHandlerSelect(HandlerQuery query) {
        List<HandlerSelectVo> handlerSelectVos = new ArrayList<>();

        if (StringUtils.isEmpty(query.getHandlerType()) || "用户".equals(query.getHandlerType())) {
            HandlerSelectVo handlerSelectVo = getUser(query);
            handlerSelectVos.add(handlerSelectVo);
        }

        if (StringUtils.isEmpty(query.getHandlerType()) || "角色".equals(query.getHandlerType())) {
            HandlerSelectVo handlerSelectVo = getRole(query);
            handlerSelectVos.add(handlerSelectVo);
        }

        if (StringUtils.isEmpty(query.getHandlerType()) || "部门".equals(query.getHandlerType())) {
            HandlerSelectVo handlerSelectVo = getDept(query);
            handlerSelectVos.add(handlerSelectVo);
        }

        return handlerSelectVos;
    }

    /**
     * 获取用户列表
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getDept(HandlerQuery query) {
        startPage();
        SysDept sysDept = new SysDept();
        if (MathUtil.isNumeric(query.getId())) {
            sysDept.setDeptId(Long.valueOf(query.getId()));
        }
        sysDept.setDeptName(query.getHandlerName());
        sysDept.getParams().put("beginTime", query.getStartTime());
        sysDept.getParams().put("endTime", query.getEndTime());
        List<SysDept> deptList = deptService.selectDeptList(sysDept);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        for (SysDept dept : deptList) {
            HandlerAuth handlerAuth = new HandlerAuth();
            handlerAuth.setId(dept.getDeptId())
                    .setStorageId("dept:" + dept.getDeptId())
                    .setHandlerName(dept.getDeptName())
                    .setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, dept.getCreateTime()));
            handlerAuths.add(handlerAuth);
        }

        return getResult(handlerAuths, new PageInfo<>(deptList).getTotal(), "部门");

    }

    /**
     * 获取角色列表
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getRole(HandlerQuery query) {
        startPage();
        SysRole sysRole = new SysRole();
        if (MathUtil.isNumeric(query.getId())) {
            sysRole.setRoleId(Long.valueOf(query.getId()));
        }
        sysRole.setRoleKey(query.getHandlerCode());
        sysRole.setRoleName(query.getHandlerName());
        sysRole.getParams().put("beginTime", query.getStartTime());
        sysRole.getParams().put("endTime", query.getEndTime());
        List<SysRole> roleList = roleService.selectRoleList(sysRole);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        for (SysRole role : roleList) {
            HandlerAuth handlerAuth = new HandlerAuth();
            handlerAuth.setId(role.getRoleId())
                    .setStorageId("role:" + role.getRoleId())
                    .setHandlerCode(role.getRoleKey())
                    .setHandlerName(role.getRoleName())
                    .setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, role.getCreateTime()));
            handlerAuths.add(handlerAuth);
        }

        return getResult(handlerAuths, new PageInfo<>(roleList).getTotal(), "角色");
    }

    /**
     * 获取用户列表
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getUser(HandlerQuery query) {
        startPage();
        SysUser sysUser = new SysUser();
        if (MathUtil.isNumeric(query.getId())) {
            sysUser.setUserId(Long.valueOf(query.getId()));
        }
        sysUser.setUserName(query.getHandlerCode());
        sysUser.setNickName(query.getHandlerName());
        if (MathUtil.isNumeric(query.getGroupId())) {
            sysUser.setDeptId(Long.valueOf(query.getGroupId()));
        }
        sysUser.getParams().put("beginTime", query.getStartTime());
        sysUser.getParams().put("endTime", query.getEndTime());
        List<SysUser> userList = userService.selectUserList(sysUser);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        for (SysUser user : userList) {
            HandlerAuth handlerAuth = new HandlerAuth();
            handlerAuth.setId(user.getUserId());
            handlerAuth.setStorageId(user.getUserId().toString());
            handlerAuth.setHandlerCode(user.getUserName());
            handlerAuth.setHandlerName(user.getNickName());
            if (user.getDept() != null) {
                handlerAuth.setGroupName(user.getDept().getDeptName());
            }
            handlerAuth.setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, user.getCreateTime()));
            handlerAuths.add(handlerAuth);
        }

        List<SysDept> deptList = deptService.selectDeptList(new SysDept());
        List<Tree> treeList = StreamUtils.toList(deptList, dept -> {
            Tree tree = new Tree();
            tree.setId(dept.getDeptId().toString());
            tree.setName(dept.getDeptName());
            tree.setParentId(dept.getParentId().toString());
            return tree;
        });
        List<TreeSelection> treeSelections = TreeUtil.buildTree(treeList);

        HandlerSelectVo handlerSelectVo = getResult(handlerAuths, new PageInfo<>(userList).getTotal(), "用户");
        handlerSelectVo.setHaveTree(true);
        handlerSelectVo.setTreeSelections(treeSelections);
        return handlerSelectVo;
    }

    private static HandlerSelectVo getResult(List<HandlerAuth> handlerAuths, long total, String handlerType) {
        FlowPage<HandlerAuth> handlerAuthPage = new FlowPage<>();
        handlerAuthPage.setCode(HttpStatus.SUCCESS);
        handlerAuthPage.setMsg("查询成功");
        handlerAuthPage.setRows(handlerAuths);
        handlerAuthPage.setTotal(total);

        HandlerSelectVo handlerSelectVo = new HandlerSelectVo();
        handlerSelectVo.setHandlerType(handlerType);
        handlerSelectVo.setHandlerAuths(handlerAuthPage);

        return handlerSelectVo;
    }

}
