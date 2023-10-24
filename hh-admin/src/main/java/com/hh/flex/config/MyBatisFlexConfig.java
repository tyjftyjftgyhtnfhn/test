package com.hh.flex.config;

import com.github.pagehelper.PageInterceptor;
import com.hh.common.core.domain.BaseEntity;
import com.hh.flex.listener.HhInsertListener;
import com.hh.flex.listener.HhUpdateListener;
import com.mybatisflex.core.FlexGlobalConfig;
import com.mybatisflex.spring.boot.MyBatisFlexCustomizer;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Mybatis支持*匹配扫描包
 *
 * @author hh
 */
@Configuration
@MapperScan("com.hh.**.mapper")
public class MyBatisFlexConfig implements MyBatisFlexCustomizer {

    @Bean
    public PageInterceptor pageInterceptor() {
        return new PageInterceptor();
    }

    @Override
    public void customize(FlexGlobalConfig globalConfig) {
        // 我们可以在这里进行一些列的初始化配置
        // 注册全局填充监听器
        globalConfig.registerInsertListener(new HhInsertListener(), BaseEntity.class);
        globalConfig.registerUpdateListener(new HhUpdateListener(), BaseEntity.class);
    }
}
