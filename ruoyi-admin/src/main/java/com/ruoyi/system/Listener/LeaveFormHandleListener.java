package com.ruoyi.system.Listener;

import org.dromara.warm.flow.core.listener.Listener;
import org.dromara.warm.flow.core.listener.ListenerVariable;
import org.springframework.stereotype.Component;

/**
 * @author vanlin
 * @className LeaveFormHandleListener
 * @description
 * @since 2024-11-2 17:01
 */
@Component
public class LeaveFormHandleListener implements Listener {
    @Override
    public void notify(ListenerVariable listenerVariable) {
        // 获取请假详情
        // 全局监听器无需处理

        // reason 请假原因
        // startTime 开始时间
        // endTime 结束时间
        // day 天数
    }
}
