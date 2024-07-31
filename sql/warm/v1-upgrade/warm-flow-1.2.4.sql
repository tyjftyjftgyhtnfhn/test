ALTER TABLE `ry-vue`.`test_leave`
    ADD COLUMN `node_type` tinyint(1) NOT NULL COMMENT '节点类型（0开始节点 1中间节点 2结束结点 3互斥网关 4并行网关）' AFTER `node_name`;

update flow_node set listener_path ='com.warm.flow.core.test.Listener.StartListener@@com.ruoyi.system.Listener.AssignmentListener@@com.warm.flow.core.test.Listener.FinishListener@@com.warm.flow.core.test.Listener.PermissionListener@@com.warm.flow.core.test.Listener.CreateListener';
