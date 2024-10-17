package com.ruoyi.system.service;

import com.github.pagehelper.PageInfo;
import com.ruoyi.common.constant.HttpStatus;
import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.mapper.SysDeptMapper;
import com.ruoyi.system.mapper.SysRoleMapper;
import com.ruoyi.system.mapper.SysUserMapper;
import com.warm.flow.core.dto.FlowPage;
import com.warm.flow.core.utils.MathUtil;
import com.warm.flow.core.utils.StreamUtils;
import com.warm.flow.ui.dto.HandlerQuery;
import com.warm.flow.ui.dto.Tree;
import com.warm.flow.ui.service.HandlerSelectService;
import com.warm.flow.ui.utils.TreeUtil;
import com.warm.flow.ui.vo.HandlerAuth;
import com.warm.flow.ui.vo.HandlerSelectVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static com.ruoyi.common.utils.PageUtils.startPage;

@Component
public class HandlerSelectServiceImpl implements HandlerSelectService {
    @Autowired
    private SysUserMapper userMapper;

    @Autowired
    private SysRoleMapper roleMapper;

    @Autowired
    private SysDeptMapper deptMapper;

    @Override
    public List<String> getHandlerType() {
        return Arrays.asList("用户", "角色", "部门");
    }

    @Override
    public HandlerSelectVo getHandlerSelect(HandlerQuery query) {

        if ("角色".equals(query.getHandlerType())) {
            return getRole(query);
        }

        if ("部门".equals(query.getHandlerType())) {
            return getDept(query);
        }

        if ("用户".equals(query.getHandlerType())) {
            return getUser(query);
        }

        return new HandlerSelectVo();
    }

    /**
     * 获取角色列表
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getRole(HandlerQuery query) {
        startPage();
        SysRole sysRole = new SysRole();
        sysRole.setRoleKey(query.getHandlerCode());
        sysRole.setRoleName(query.getHandlerName());
        sysRole.getParams().put("beginTime", query.getBeginTime());
        sysRole.getParams().put("endTime", query.getEndTime());
        // 查询角色列表
        List<SysRole> roleList = roleMapper.selectRoleList(sysRole);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        // 遍历角色数据，封装为组件可识别的数据
        for (SysRole role : roleList) {
            handlerAuths.add(new HandlerAuth()
                    .setStorageId("role:" + role.getRoleId()) // 前面拼接role:  是为了防止用户、角色的主键重复
                    .setHandlerCode(role.getRoleKey())
                    .setHandlerName(role.getRoleName())
                    .setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, role.getCreateTime())));
        }
        return getResult(handlerAuths, new PageInfo<>(roleList).getTotal());
    }

    /**
     * 获取用户列表
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getDept(HandlerQuery query) {
        startPage();
        SysDept sysDept = new SysDept();
        sysDept.setDeptName(query.getHandlerName());
        sysDept.getParams().put("beginTime", query.getBeginTime());
        sysDept.getParams().put("endTime", query.getEndTime());
        // 查询部门列表
        List<SysDept> deptList = deptMapper.selectDeptList(sysDept);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        // 遍历部门数据，封装为组件可识别的数据
        for (SysDept dept : deptList) {
            handlerAuths.add(new HandlerAuth()
                    .setStorageId("dept:" + dept.getDeptId()) // 前面拼接dept:  是为了防止用户、角色的主键重复
                    .setHandlerName(dept.getDeptName())
                    .setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, dept.getCreateTime())));
        }

        return getResult(handlerAuths, new PageInfo<>(deptList).getTotal());
    }

    /**
     * 获取用户列表, 同时构建左侧部门树状结构
     * @param query 查询条件
     * @return HandlerSelectVo
     */
    private HandlerSelectVo getUser(HandlerQuery query) {
        startPage();
        SysUser sysUser = new SysUser();
        sysUser.setUserName(query.getHandlerCode());
        sysUser.setNickName(query.getHandlerName());
        // 办理人用户选择列表，需要展示左侧树状部门，所以可能会通过部门id
        if (MathUtil.isNumeric(query.getGroupId())) {
            sysUser.setDeptId(Long.valueOf(query.getGroupId()));
        }
        sysUser.getParams().put("beginTime", query.getBeginTime());
        sysUser.getParams().put("endTime", query.getEndTime());
        // 查询用户列表
        List<SysUser> userList = userMapper.selectUserList(sysUser);

        List<HandlerAuth> handlerAuths = new ArrayList<>();
        // 遍历部门数据，封装为组件可识别的数据
        for (SysUser user : userList) {
            handlerAuths.add(new HandlerAuth()
                    .setStorageId(user.getUserId().toString())
                    .setHandlerCode(user.getUserName())
                    .setHandlerName(user.getNickName())
                    .setCreateTime(DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD_HH_MM_SS, user.getCreateTime()))
                    .setGroupName(user.getDept() != null ? user.getDept().getDeptName() : ""));
        }
        HandlerSelectVo handlerSelectVo = getResult(handlerAuths, new PageInfo<>(userList).getTotal());

        // 查询部门列表，构建树状结构
        List<SysDept> deptList = deptMapper.selectDeptList(new SysDept());
        List<Tree> treeList = StreamUtils.toList(deptList, dept ->
                new Tree().setId(dept.getDeptId().toString())
                .setName(dept.getDeptName())
                .setParentId(dept.getParentId().toString()));
        // 通过递归，构建树状结构
        handlerSelectVo.setTreeSelections(TreeUtil.buildTree(treeList));
        return handlerSelectVo;
    }

    private static HandlerSelectVo getResult(List<HandlerAuth> handlerAuths, long total) {
        return new HandlerSelectVo().setHandlerAuths(new FlowPage<HandlerAuth>()
                .setCode(HttpStatus.SUCCESS)
                .setMsg("查询成功")
                .setRows(handlerAuths)
                .setTotal(total));
    }

}
