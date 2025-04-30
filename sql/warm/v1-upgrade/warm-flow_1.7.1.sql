CREATE TABLE `contract_process` (
                                    `id` bigint NOT NULL COMMENT '合同流程ID（主键）',
                                    `contract_name` varchar(255) NOT NULL COMMENT '合同名称',
                                    `contract_type` varchar(100) DEFAULT NULL COMMENT '合同类型（如采购、销售等）',
                                    `structure_and_nature` text COMMENT '合同结构和性质描述',
                                    `proposed_conditions` text COMMENT '拟定的合同条件',
                                    `negotiation_content` text COMMENT '谈判内容',
                                    `negotiation_result` varchar(50) DEFAULT NULL COMMENT '谈判结果（如成功、有异议等）',
                                    `adjustment_scheme` text COMMENT '协商后的调整方案',
                                    `sign_date` datetime DEFAULT NULL COMMENT '合同签订日期',
                                    `signer` varchar(100) DEFAULT NULL COMMENT '签订人',
                                    `filing_date` datetime DEFAULT NULL COMMENT '备案日期',
                                    `filing_department` varchar(100) DEFAULT NULL COMMENT '备案部门',
                                    `instance_id` bigint DEFAULT NULL COMMENT '流程实例的id',
                                    `node_code` varchar(100) DEFAULT NULL COMMENT '节点编码',
                                    `node_name` varchar(100) DEFAULT NULL COMMENT '流程节点名称',
                                    `node_type` tinyint(1) NOT NULL COMMENT '节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                                    `flow_status` varchar(20) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '流程状态（0待提交 1审批中 2 审批通过 3自动通过 4终止 5作废 6撤销 7取回  8已完成 9已退回 10失效）',
                                    `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
                                    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                    `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
                                    `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                    `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB COMMENT='合同流程表';

INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2007, '合同流程', 1061, 1, 'process', 'system/process/index', NULL, '', 1, 0, 'C', '0', '0', 'system:process:list', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '合同流程菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2008, '合同流程查询', 2007, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:process:query', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2009, '合同流程新增', 2007, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:process:add', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2010, '合同流程修改', 2007, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:process:edit', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2011, '合同流程删除', 2007, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:process:remove', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2012, '合同流程导出', 2007, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:process:export', '#', 'admin', '2025-04-30 11:39:13', '', NULL, '');

ALTER TABLE `flow_his_task` MODIFY COLUMN `ext` text NULL COMMENT '业务详情 存业务表对象json字符串' AFTER `variable`
