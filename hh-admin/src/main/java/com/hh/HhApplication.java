package com.hh;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;

/**
 * 启动程序
 *
 * @author hh
 */
@SpringBootApplication(exclude = { DataSourceAutoConfiguration.class })
public class HhApplication
{
    public static void main(String[] args)
    {
        // System.setProperty("spring.devtools.restart.enabled", "false");
        SpringApplication.run(HhApplication.class, args);
        System.out.println("(♥◠‿◠)ﾉﾞ  启动成功   ლ(´ڡ`ლ)ﾞ");
        System.out.println("----------------------------------------------------");
        System.out.println("   接口文档地址：http://localhost/dev-api/doc.html");

        System.out.println("----------------------------------------------------");
    }
}
