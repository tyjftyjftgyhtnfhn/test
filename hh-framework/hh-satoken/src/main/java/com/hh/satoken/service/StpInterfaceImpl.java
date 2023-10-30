package com.hh.satoken.service;

import cn.dev33.satoken.stp.StpInterface;
import com.hh.common.constant.UserConstants;
import com.hh.security.utils.SecurityUtils;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

/**
 * 自定义权限验证接口扩展
 *
 * @author hh
 */
@Component
public class StpInterfaceImpl implements StpInterface {

    /**
     * 返回一个账号所拥有的权限码集合
     */
    @Override
    public List<String> getPermissionList(Object loginId, String loginType) {
        if (SecurityUtils.getLoginUser() != null) {
            return new ArrayList<>(SecurityUtils.getLoginUser().getPermissions());
        }
        return new ArrayList<>();

    }

    /**
     * 返回一个账号所拥有的角色标识集合
     */
    @Override
    public List<String> getRoleList(Object loginId, String loginType) {
        if (SecurityUtils.getLoginUser() != null) {
            Set<String> rolePermissions = SecurityUtils.getLoginUser().getRolePermissions();
            for (String rolePermission : rolePermissions) {
                // 管理员有所有权限
                if (UserConstants.SUPER_ADMIN.equals(rolePermission)) {
                    rolePermissions.add("*");
                }
            }
            return new ArrayList<>(rolePermissions);
        }
        return new ArrayList<>();
    }

}
