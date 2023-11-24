package com.hh.security.web.service;

import cn.dev33.satoken.stp.StpUtil;
import com.hh.common.constant.CacheConstants;
import com.hh.common.utils.ServletUtils;
import com.hh.common.utils.ip.AddressUtils;
import com.hh.common.utils.ip.IpUtils;
import com.hh.redis.cache.CacheUtil;
import com.hh.satoken.helper.LoginHelper;
import com.hh.system.api.model.LoginUser;
import eu.bitwalker.useragentutils.UserAgent;
import org.springframework.stereotype.Component;

/**
 * token验证处理
 *
 * @author hh
 */
@Component
public class TokenService {

    /**
     * 创建令牌
     *
     * @param loginUser 用户信息
     * @return 令牌
     */
    public String createToken(LoginUser loginUser) {
        String token = StpUtil.getTokenValue();
        loginUser.setToken(token);
        setUserAgent(loginUser);
        loginUser.setLoginTime(System.currentTimeMillis());
        LoginHelper.set(loginUser);
        CacheUtil.setCacheObject(CacheConstants.ONLINE_TOKEN_KEY + ":" + token, loginUser);
        return token;
    }

    /**
     * 设置用户代理信息
     *
     * @param loginUser 登录信息
     */
    public void setUserAgent(LoginUser loginUser) {
        UserAgent userAgent = UserAgent.parseUserAgentString(ServletUtils.getRequest().getHeader("User-Agent"));
        String ip = IpUtils.getIpAddr();
        loginUser.setIpaddr(ip);
        loginUser.setLoginLocation(AddressUtils.getRealAddressByIP(ip));
        loginUser.setBrowser(userAgent.getBrowser().getName());
        loginUser.setOs(userAgent.getOperatingSystem().getName());
    }

}
