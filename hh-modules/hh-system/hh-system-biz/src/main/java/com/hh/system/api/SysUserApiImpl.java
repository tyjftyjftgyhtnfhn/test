package com.hh.system.api;

import com.hh.system.api.domain.SysUser;
import com.hh.system.service.ISysUserServeice;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 用户 对外api实现业务层
 *
 * @author hh
 */
@Service
public class SysUserApiImpl implements ISysUserApi {

    @Resource
    private ISysUserServeice userServeice;

    /**
     * 通过用户名查询用户
     *
     * @param userName 用户名
     * @return 用户对象信息
     */
    @Override
    public SysUser selectUserByUserName(String userName) {
        return userServeice.selectUserByUserName(userName);
    }

    /**
     * 通过用户ID查询用户
     *
     * @param userId 用户ID
     * @return 用户对象信息
     */
    @Override
    public SysUser selectUserById(Long userId) {
        return userServeice.selectUserById(userId);
    }

    /**
     * 校验用户名称是否唯一
     *
     * @param user 用户信息
     * @return 结果
     */
    @Override
    public boolean checkUserNameUnique(SysUser user) {
        return userServeice.checkUserNameUnique(user);
    }

    /**
     * 注册用户信息
     *
     * @param user 用户信息
     * @return 结果
     */
    @Override
    public boolean registerUser(SysUser user) {
        return userServeice.registerUser(user);
    }

    /**
     * 修改用户基本信息
     *
     * @param user 用户信息
     * @return 结果
     */
    @Override
    public int updateUserProfile(SysUser user) {
        return userServeice.updateUserProfile(user);
    }

}
