package com.ruoyi.system.Listener;

import com.ruoyi.system.service.ITestLeaveService;
import org.dromara.warm.flow.core.listener.Listener;
import org.dromara.warm.flow.core.listener.ListenerVariable;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;

/**
 * @author vanlin
 * @className TestLeaveFormLoadListener
 * @description
 * @since 2024-11-2 17:01
 */
@Component
public class TestLeaveFormLoadListener  implements Listener {
    @Resource
    private ITestLeaveService testLeaveService;

    @Override
    public void notify(ListenerVariable listenerVariable) {
        // 获取请假详情
    }
}
