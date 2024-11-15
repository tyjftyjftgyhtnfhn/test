package com.ruoyi.system.config;

import com.ruoyi.system.handle.CustomCheckAuthHander;
import com.ruoyi.system.handle.CustomDataFillHandler;
import org.dromara.warm.flow.core.handler.CheckAuthHander;
import org.dromara.warm.flow.core.handler.DataFillHandler;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * warm-flow配置文件
 *
 * @author warm
 */
@Configuration
public class WarmFlowConfig {

    /**
     * 自定义填充 （可配置文件注入，也可用@Bean/@Component方式）
     */
    @Bean
    public DataFillHandler dataFillHandler() {
        return new CustomDataFillHandler();
    }

    /**
     * 权限校验器 （可配置文件注入，也可用@Bean/@Component方式）
     */
    @Bean
    public CheckAuthHander checkAuthHander() {
        return new CustomCheckAuthHander();
    }

//    /**
//     * 全家租户处理器（可配置文件注入，也可用@Bean/@Component方式）
//     */
//    @Bean
//    public TenantHandler tenantHandler() {
//        return new CustomTenantHandler();
//    }
}
