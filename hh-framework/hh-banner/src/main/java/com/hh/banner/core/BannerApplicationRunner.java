package com.hh.banner.core;

import cn.hutool.core.thread.ThreadUtil;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.util.concurrent.TimeUnit;

/**
 * @description:  目启动成功后，提供文档相关的地址
 * @author minliuhua
 * @date: 2023/3/31 14:55
 */
@Component
public class BannerApplicationRunner implements ApplicationRunner {

    @Override
    public void run(ApplicationArguments args) {
        ThreadUtil.execute(() -> {
            ThreadUtil.sleep(2, TimeUnit.SECONDS); // 延迟 1 秒，保证输出到结尾
            System.out.println("\n(♥◠‿◠)ﾉﾞ  启动成功   ლ(´ڡ`ლ)ﾞ");
            System.out.println("----------------------------------------------------------\n\t");
            System.out.println("    接口文档地址：http://localhost:81/dev-api/doc.html");

            System.out.println("\n----------------------------------------------------------\n\t");
        });
    }


}
