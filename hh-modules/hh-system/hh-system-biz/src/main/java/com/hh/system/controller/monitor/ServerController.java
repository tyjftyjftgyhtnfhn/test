package com.hh.system.controller.monitor;

import cn.dev33.satoken.annotation.SaCheckPermission;
import com.hh.common.config.HhConfig;
import com.hh.common.core.domain.AjaxResult;
import com.hh.system.domain.Server;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

/**
 * 服务器监控
 *
 * @author hh
 */
@RestController
@RequestMapping("/monitor/server")
public class ServerController {
    @Resource
    private HhConfig hhConfig;

    @SaCheckPermission("monitor:server:list")
    @GetMapping()
    public AjaxResult getInfo() throws Exception {
        if (hhConfig.isDemoEnabled()) {
            return AjaxResult.success(null);
        }
        Server server = new Server();
        server.copyTo();
        return AjaxResult.success(server);
    }
}
