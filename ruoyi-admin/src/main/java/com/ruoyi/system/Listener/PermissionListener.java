package com.ruoyi.system.Listener;

import com.ruoyi.system.domain.TestLeave;
import com.warm.flow.core.entity.Instance;
import com.warm.flow.core.listener.Listener;
import com.warm.flow.core.listener.ListenerVariable;
import com.warm.flow.core.listener.NodePermission;
import com.warm.tools.utils.ObjectUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Component
public class PermissionListener implements Listener {

    private static final Logger log = LoggerFactory.getLogger(PermissionListener.class);

    @Override
    public void notify(ListenerVariable variable) {
        log.info("权限监听器开始");
        Instance instance = variable.getInstance();
//        List<NodePermission> nodePermissionList = new ArrayList<>();
//        // 动态传入组件权限标识
//        NodePermission nodePermission1 = new NodePermission();
//        NodePermission nodePermission2 = new NodePermission();
//        NodePermission nodePermission3 = new NodePermission();
//        nodePermission1.setNodeCode("1");
//        nodePermission1.setPermissionFlag("role:1,role:2,role:100");
//        nodePermission2.setNodeCode("2");
//        nodePermission2.setPermissionFlag("role:1,role:2,role:100");
//        nodePermission3.setNodeCode("3");
//        nodePermission3.setPermissionFlag("role:1,role:2,role:100,role:101");
//
//        nodePermissionList.add(nodePermission1);
//        nodePermissionList.add(nodePermission2);
//        nodePermissionList.add(nodePermission3);
//        variable.setNodePermissionList(nodePermissionList);
        Map<String, Object> variableMap = variable.getVariable();
        if (ObjectUtil.isNotNull(variableMap)) {
            TestLeave testLeave = (TestLeave) variableMap.get("testLeave");
        }
        log.info("权限监听器结束");
    }
}
