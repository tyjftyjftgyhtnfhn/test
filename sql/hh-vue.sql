/*
 Navicat Premium Data Transfer

 Source Server         : 本人mysql
 Source Server Type    : MySQL
 Source Server Version : 50742
 Source Host           : localhost:3306
 Source Schema         : hh-vue

 Target Server Type    : MySQL
 Target Server Version : 50742
 File Encoding         : 65001

 Date: 19/10/2023 16:23:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for flow_definition
-- ----------------------------
DROP TABLE IF EXISTS `flow_definition`;
CREATE TABLE `flow_definition`  (
                                    `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键id',
                                    `flow_code` varchar(40) NOT NULL COMMENT '流程编码',
                                    `flow_name` varchar(100) NOT NULL COMMENT '流程名称',
                                    `version` varchar(20) NOT NULL COMMENT '流程版本',
                                    `is_publish` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否发布（0未发布 1已发布 9失效）',
                                    `from_custom` char(1) NULL DEFAULT 'N' COMMENT '审批表单是否自定义（Y是 N否）',
                                    `from_path` varchar(100) NULL DEFAULT NULL COMMENT '审批表单路径',
                                    `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                    `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                    PRIMARY KEY (`id`) USING BTREE,
                                    UNIQUE INDEX `flow_code_version`(`flow_code`, `version`) USING BTREE
) ENGINE = InnoDB COMMENT = '流程定义表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flow_definition
-- ----------------------------
INSERT INTO `flow_definition` VALUES (1164575944237780992, 'leaveFlow-serial1', '请假流程-串行1', '1.0', 1, 'N', 'test/leave/approve', '2023-10-19 14:49:02', '2023-10-19 15:06:16');
INSERT INTO `flow_definition` VALUES (1164575944237780993, 'leaveFlow-serial2', '请假流程-串行2', '1.0', 1, 'N', 'test/leave/approve', '2023-10-19 14:49:02', '2023-10-19 15:32:54');
INSERT INTO `flow_definition` VALUES (1164575944237780994, 'leaveFlow-parallel1', '请假流程-并行1', '1.0', 1, 'N', 'test/leave/approve', '2023-10-19 14:49:02', '2023-10-19 16:12:37');
INSERT INTO `flow_definition` VALUES (1164575944237780995, 'leaveFlow-parallel2', '请假流程-并行2', '1.0', 1, 'N', 'test/leave/approve', '2023-10-19 14:49:02', '2023-10-19 16:19:18');

-- ----------------------------
-- Table structure for flow_his_task
-- ----------------------------
DROP TABLE IF EXISTS `flow_his_task`;
CREATE TABLE `flow_his_task`  (
                                  `id` bigint(40) UNSIGNED NOT NULL COMMENT '主键id',
                                  `definition_id` bigint(20) NOT NULL COMMENT '对应flow_definition表的id',
                                  `instance_id` bigint(20) NOT NULL COMMENT '对应flow_instance表的id',
                                  `tenant_id` bigint(20) NULL DEFAULT NULL COMMENT '租户id',
                                  `node_code` varchar(100) NULL DEFAULT NULL COMMENT '开始节点编码',
                                  `node_name` varchar(100) NULL DEFAULT NULL COMMENT '开始节点名称',
                                  `node_type` tinyint(1) NOT NULL COMMENT '开始节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                                  `target_node_code` varchar(100) NULL DEFAULT NULL COMMENT '目标节点编码',
                                  `target_node_name` varchar(100) NULL DEFAULT NULL COMMENT '结束节点名称',
                                  `approver` varchar(40) NULL DEFAULT NULL COMMENT '审批者',
                                  `permission_flag` varchar(200) NULL DEFAULT NULL COMMENT '权限标识（权限类型:权限标识，可以多个，如role:1,role:2)',
                                  `flow_status` tinyint(1) NOT NULL COMMENT '流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）',
                                  `gateway_node` varchar(40) NULL DEFAULT NULL COMMENT '所属并行网关节点编码',
                                  `message` varchar(500) NULL DEFAULT NULL COMMENT '审批意见',
                                  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '历史任务记录表' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of flow_his_task
-- ----------------------------
INSERT INTO `flow_his_task` VALUES (1164580349263613953, 1164575944237780992, 1164580349263613952, 103, '2', '待提交', 1, '3', '组长审批', '1', 'role:1,role:2', 2, NULL, NULL, '2023-10-19 15:09:36', '2023-10-19 15:09:36');
INSERT INTO `flow_his_task` VALUES (1164581119597875200, 1164575944237780992, 1164580349263613952, 103, '3', '组长审批', 1, '4', '部门经理审批', '1', 'role:1,role:3', 2, NULL, '3213', '2023-10-19 15:11:19', '2023-10-19 15:11:19');
INSERT INTO `flow_his_task` VALUES (1164581551309197312, 1164575944237780992, 1164580349263613952, 103, '4', '部门经理审批', 1, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 15:11:23', '2023-10-19 15:11:23');
INSERT INTO `flow_his_task` VALUES (1164581570317783040, 1164575944237780992, 1164580349263613952, 103, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 1, 'fa0fe17b-66d2-458d-b420-fec5cb14f73d', '结束', '1', 'role:1,role:3', 8, NULL, '321', '2023-10-19 15:11:56', '2023-10-19 15:11:56');
INSERT INTO `flow_his_task` VALUES (1164581806301908993, 1164575944237780992, 1164581806301908992, 103, '2', '待提交', 1, '3', '组长审批', '1', 'role:1,role:2', 2, NULL, NULL, '2023-10-19 15:12:22', '2023-10-19 15:12:22');
INSERT INTO `flow_his_task` VALUES (1164581814954758144, 1164575944237780992, 1164581806301908992, 103, '3', '组长审批', 1, '4', '部门经理审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 15:12:27', '2023-10-19 15:12:27');
INSERT INTO `flow_his_task` VALUES (1164581837847269376, 1164575944237780992, 1164581806301908992, 103, '4', '部门经理审批', 1, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 15:12:30', '2023-10-19 15:12:30');
INSERT INTO `flow_his_task` VALUES (1164581848962174976, 1164575944237780992, 1164581806301908992, 103, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 1, 'fa0fe17b-66d2-458d-b420-fec5cb14f73d', '结束', '1', 'role:1,role:3', 8, NULL, '312', '2023-10-19 15:12:38', '2023-10-19 15:12:38');
INSERT INTO `flow_his_task` VALUES (1164581933066358785, 1164575944237780992, 1164581933066358784, 103, '2', '待提交', 1, '3', '组长审批', '1', 'role:1,role:2', 2, NULL, NULL, '2023-10-19 15:12:52', '2023-10-19 15:12:52');
INSERT INTO `flow_his_task` VALUES (1164581942667120640, 1164575944237780992, 1164581933066358784, 103, '3', '组长审批', 1, '4', '部门经理审批', '1', 'role:1,role:3', 2, NULL, '31', '2023-10-19 15:13:00', '2023-10-19 15:13:00');
INSERT INTO `flow_his_task` VALUES (1164581976171220992, 1164575944237780992, 1164581933066358784, 103, '4', '部门经理审批', 1, '2', '待提交', '1', 'role:1,role:3', 9, NULL, '321', '2023-10-19 15:13:04', '2023-10-19 15:13:04');
INSERT INTO `flow_his_task` VALUES (1164587037500772353, 1164575944237780993, 1164587037500772352, 103, '2', '待提交', 1, '3', '组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 15:33:10', '2023-10-19 15:33:10');
INSERT INTO `flow_his_task` VALUES (1164587049387429888, 1164575944237780993, 1164587037500772352, 103, '3', '组长审批', 1, '4,7', '大组长审批,董事长审批', '1', 'role:1,role:3', 2, NULL, 'eqwe', '2023-10-19 15:33:25', '2023-10-19 15:33:25');
INSERT INTO `flow_his_task` VALUES (1164587114877292544, 1164575944237780993, 1164587037500772352, 103, '4', '大组长审批', 1, NULL, NULL, NULL, 'role:1,role:3', 8, NULL, NULL, '2023-10-19 15:33:36', '2023-10-19 15:33:36');
INSERT INTO `flow_his_task` VALUES (1164587114877292545, 1164575944237780993, 1164587037500772352, 103, '7', '董事长审批', 1, '8', '结束', '1', 'role:1,role:3', 8, NULL, 'ewqe', '2023-10-19 15:33:36', '2023-10-19 15:33:36');
INSERT INTO `flow_his_task` VALUES (1164587264437784577, 1164575944237780993, 1164587264437784576, 103, '2', '待提交', 1, '3', '组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 15:34:09', '2023-10-19 15:34:09');
INSERT INTO `flow_his_task` VALUES (1164587297757335552, 1164575944237780993, 1164587264437784576, 103, '3', '组长审批', 1, '4,7', '大组长审批,董事长审批', '1', 'role:1,role:3', 2, NULL, 'ewqe', '2023-10-19 15:34:19', '2023-10-19 15:34:19');
INSERT INTO `flow_his_task` VALUES (1164587342531530752, 1164575944237780993, 1164587264437784576, 103, '4', '大组长审批', 1, '6', '部门经理审批', '1', 'role:1,role:3', 2, NULL, 'ewq', '2023-10-19 15:34:23', '2023-10-19 15:34:23');
INSERT INTO `flow_his_task` VALUES (1164587358507634688, 1164575944237780993, 1164587264437784576, 103, '6', '部门经理审批', 1, '4', '大组长审批', '1', 'role:1,role:3', 9, NULL, '132', '2023-10-19 15:37:53', '2023-10-19 15:37:53');
INSERT INTO `flow_his_task` VALUES (1164593520909094913, 1164575944237780994, 1164593520909094912, 103, '2', '待提交', 1, '3', '小组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 15:58:56', '2023-10-19 15:58:56');
INSERT INTO `flow_his_task` VALUES (1164593534066626560, 1164575944237780994, 1164593520909094912, 103, '3', '小组长审批', 1, '5,7', '大组长审批,hr审批', '1', 'role:1,role:3', 2, NULL, '312', '2023-10-19 15:59:10', '2023-10-19 15:59:10');
INSERT INTO `flow_his_task` VALUES (1164593593000792064, 1164575944237780994, 1164593520909094912, 103, '5', '大组长审批', 1, '6', '部门经理审批', '1', 'role:1,role:3', 2, NULL, '3213', '2023-10-19 16:00:01', '2023-10-19 16:00:01');
INSERT INTO `flow_his_task` VALUES (1164593593000792065, 1164575944237780994, 1164593520909094912, 103, '7', 'hr审批', 1, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 16:00:27', '2023-10-19 16:00:27');
INSERT INTO `flow_his_task` VALUES (1164593806302121984, 1164575944237780994, 1164593520909094912, 103, '6', '部门经理审批', 1, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 16:00:03', '2023-10-19 16:00:03');
INSERT INTO `flow_his_task` VALUES (1164593917061107712, 1164575944237780994, 1164593520909094912, 103, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', 1, 'd34fb004-0bf5-4ad7-8e05-82200e6f9e78', '结束', '1', 'role:1,role:3', 8, NULL, '123', '2023-10-19 16:09:01', '2023-10-19 16:09:01');
INSERT INTO `flow_his_task` VALUES (1164597013522812929, 1164575944237780994, 1164597013522812928, 103, '2', '待提交', 1, '3', '小组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 16:12:48', '2023-10-19 16:12:48');
INSERT INTO `flow_his_task` VALUES (1164597024310562816, 1164575944237780994, 1164597013522812928, 103, '3', '小组长审批', 1, '5,7', '大组长审批,hr审批', '1', 'role:1,role:3', 2, NULL, 'undefined', '2023-10-19 16:12:57', '2023-10-19 16:12:57');
INSERT INTO `flow_his_task` VALUES (1164599416678649857, 1164575944237780995, 1164599416678649856, 103, '2', '待提交', 1, '3', '小组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 16:22:22', '2023-10-19 16:22:22');
INSERT INTO `flow_his_task` VALUES (1164599434819014656, 1164575944237780995, 1164599416678649856, 103, '3', '小组长审批', 1, '5,7', '大组长审批,董事长审批', '1', 'role:1,role:3', 2, NULL, '312', '2023-10-19 16:22:41', '2023-10-19 16:22:41');
INSERT INTO `flow_his_task` VALUES (1164599514024251392, 1164575944237780995, 1164599416678649856, 103, '5', '大组长审批', 1, '6', '部门经理审批', '1', 'role:1,role:3', 2, NULL, '312', '2023-10-19 16:22:46', '2023-10-19 16:22:46');
INSERT INTO `flow_his_task` VALUES (1164599514024251393, 1164575944237780995, 1164599416678649856, 103, '7', '董事长审批', 1, NULL, NULL, NULL, 'role:1,role:3', 8, NULL, NULL, '2023-10-19 16:22:48', '2023-10-19 16:22:48');
INSERT INTO `flow_his_task` VALUES (1164599531829071872, 1164575944237780995, 1164599416678649856, 103, '6', '部门经理审批', 1, '8', '结束1', '1', 'role:1,role:3', 8, NULL, '3123', '2023-10-19 16:22:48', '2023-10-19 16:22:48');
INSERT INTO `flow_his_task` VALUES (1164599637374537729, 1164575944237780995, 1164599637374537728, 103, '2', '待提交', 1, '3', '小组长审批', '1', 'role:1,role:3', 2, NULL, NULL, '2023-10-19 16:23:13', '2023-10-19 16:23:13');
INSERT INTO `flow_his_task` VALUES (1164599647692525568, 1164575944237780995, 1164599637374537728, 103, '3', '小组长审批', 1, '5,7', '大组长审批,董事长审批', '1', 'role:1,role:3', 2, NULL, '321', '2023-10-19 16:23:25', '2023-10-19 16:23:25');

-- ----------------------------
-- Table structure for flow_instance
-- ----------------------------
DROP TABLE IF EXISTS `flow_instance`;
CREATE TABLE `flow_instance`  (
                                  `id` bigint(20) NOT NULL COMMENT '主键id',
                                  `definition_id` bigint(20) NOT NULL COMMENT '对应flow_definition表的id',
                                  `business_id` varchar(40) NOT NULL COMMENT '业务id',
                                  `node_type` tinyint(1) NOT NULL COMMENT '结点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                                  `node_code` varchar(40) NOT NULL COMMENT '流程节点编码',
                                  `node_name` varchar(100) NULL DEFAULT NULL COMMENT '流程节点名称',
                                  `flow_status` tinyint(1) NOT NULL COMMENT '流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）',
                                  `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                  `ext` varchar(500) NULL DEFAULT NULL COMMENT '扩展字段',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '流程实例表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flow_instance
-- ----------------------------
INSERT INTO `flow_instance` VALUES (1164580349263613952, 1164575944237780992, '1714900822741094400', 1, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 8, '1', '2023-10-19 15:06:32', '2023-10-19 15:11:56', NULL);
INSERT INTO `flow_instance` VALUES (1164581806301908992, 1164575944237780992, '1714902279766806528', 1, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 8, '1', '2023-10-19 15:12:20', '2023-10-19 15:12:38', NULL);
INSERT INTO `flow_instance` VALUES (1164581933066358784, 1164575944237780992, '1714902406527062016', 1, '2', '待提交', 9, '1', '2023-10-19 15:12:50', '2023-10-19 15:13:04', NULL);
INSERT INTO `flow_instance` VALUES (1164587037500772352, 1164575944237780993, '1714907510969864192', 1, '4', '大组长审批', 8, '1', '2023-10-19 15:33:07', '2023-10-19 15:33:36', NULL);
INSERT INTO `flow_instance` VALUES (1164587264437784576, 1164575944237780993, '1714907737898487808', 1, '4', '大组长审批', 9, '1', '2023-10-19 15:34:01', '2023-10-19 15:37:53', NULL);
INSERT INTO `flow_instance` VALUES (1164593520909094912, 1164575944237780994, '1714913994382381056', 1, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', 8, '1', '2023-10-19 15:58:52', '2023-10-19 16:09:01', NULL);
INSERT INTO `flow_instance` VALUES (1164597013522812928, 1164575944237780994, '1714917487008681984', 1, '5', '大组长审批', 1, '1', '2023-10-19 16:12:45', '2023-10-19 16:12:57', NULL);
INSERT INTO `flow_instance` VALUES (1164599416678649856, 1164575944237780995, '1714919890160324608', 1, '6', '部门经理审批', 8, '1', '2023-10-19 16:22:18', '2023-10-19 16:22:48', NULL);
INSERT INTO `flow_instance` VALUES (1164599637374537728, 1164575944237780995, '1714920110856212480', 1, '5', '大组长审批', 1, '1', '2023-10-19 16:23:11', '2023-10-19 16:23:25', NULL);

-- ----------------------------
-- Table structure for flow_node
-- ----------------------------
DROP TABLE IF EXISTS `flow_node`;
CREATE TABLE `flow_node`  (
                              `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键id',
                              `node_type` tinyint(1) NOT NULL COMMENT '节点类型（0开始节点 1中间节点 2结束结点 3互斥网关 4并行网关）',
                              `definition_id` bigint(20) NOT NULL COMMENT '流程定义id',
                              `node_code` varchar(100) NOT NULL COMMENT '流程节点编码',
                              `node_name` varchar(100) NULL DEFAULT NULL COMMENT '流程节点名称',
                              `permission_flag` varchar(200) NULL DEFAULT NULL COMMENT '权限标识（权限类型:权限标识，可以多个，如role:1,role:2)',
                              `coordinate` varchar(100) NULL DEFAULT NULL COMMENT '坐标',
                              `version` varchar(20) NOT NULL COMMENT '版本',
                              `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                              `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                              PRIMARY KEY (`id`) USING BTREE,
                              UNIQUE INDEX `info_id_code`(`definition_id`, `node_code`) USING BTREE COMMENT '保证一个流程中node_code是唯一的'
) ENGINE = InnoDB COMMENT = '流程结点表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flow_node
-- ----------------------------
INSERT INTO `flow_node` VALUES (1164580198503550977, 0, 1164575944237780992, '1', '开始', NULL, '120,280|120,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164580198503550979, 1, 1164575944237780992, '2', '待提交', 'role:1,role:2', '280,280|280,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164580198503550981, 1, 1164575944237780992, '3', '组长审批', 'role:1,role:3', '480,280|480,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164580198503550983, 1, 1164575944237780992, '4', '部门经理审批', 'role:1,role:3', '700,280|700,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164580198503550986, 1, 1164575944237780992, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 'role:1,role:3', '920,280|920,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164580198503550988, 2, 1164575944237780992, 'fa0fe17b-66d2-458d-b420-fec5cb14f73d', '结束', NULL, '1120,280|1120,280', '1.0', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_node` VALUES (1164586942411706369, 0, 1164575944237780993, '1', '开始', NULL, '140,300|140,300', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706371, 1, 1164575944237780993, '2', '待提交', 'role:1,role:3', '300,300|300,300', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706373, 1, 1164575944237780993, '3', '组长审批', 'role:1,role:3', '500,300|500,300', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706375, 3, 1164575944237780993, '50a177f6-d9a7-44e8-96d6-afc6d1362192', NULL, NULL, '660,300', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706378, 1, 1164575944237780993, '4', '大组长审批', 'role:1,role:3', '820,200|820,200', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706380, 1, 1164575944237780993, '6', '部门经理审批', 'role:1,role:3', '1040,200|1040,200', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706383, 2, 1164575944237780993, '8', '结束', NULL, '1200,300|1200,300', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164586942411706384, 1, 1164575944237780993, '7', '董事长审批', 'role:1,role:3', '820,380|820,380', '1.0', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_node` VALUES (1164596864557912065, 0, 1164575944237780994, '1', '开始', NULL, '140,180|140,180', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912067, 1, 1164575944237780994, '2', '待提交', 'role:1,role:3', '280,180|280,180', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912069, 1, 1164575944237780994, '3', '小组长审批', 'role:1,role:3', '480,180|480,180', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912071, 4, 1164575944237780994, 'f06c0d62-3983-4503-ad1f-f581a89727e6', NULL, NULL, '640,180', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912074, 1, 1164575944237780994, '5', '大组长审批', 'role:1,role:3', '880,140|880,140', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912076, 1, 1164575944237780994, '6', '部门经理审批', 'role:1,role:3', '1100,140|1100,140', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912078, 4, 1164575944237780994, 'd7de884d-e86f-4483-be14-b4350d93a079', NULL, NULL, '1100,300', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912080, 1, 1164575944237780994, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', 'role:1,role:3', '1100,440|1100,440', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912082, 2, 1164575944237780994, 'd34fb004-0bf5-4ad7-8e05-82200e6f9e78', '结束', NULL, '1100,600|1100,600', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164596864557912083, 1, 1164575944237780994, '7', 'hr审批', 'role:1,role:3', '880,300|880,300', '1.0', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_node` VALUES (1164598472893140993, 0, 1164575944237780995, '1', '开始', NULL, '140,220|140,220', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893140995, 1, 1164575944237780995, '2', '待提交', 'role:1,role:3', '300,220|300,220', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893140997, 1, 1164575944237780995, '3', '小组长审批', 'role:1,role:3', '500,220|500,220', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893140999, 4, 1164575944237780995, 'e8d342f3-1353-415f-af62-c02f33a083bd', NULL, NULL, '660,220', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893141002, 1, 1164575944237780995, '5', '大组长审批', 'role:1,role:3', '820,120|820,120', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893141004, 1, 1164575944237780995, '6', '部门经理审批', 'role:1,role:3', '1040,120|1040,120', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893141006, 2, 1164575944237780995, '8', '结束1', NULL, '1240,120|1240,120', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893141007, 1, 1164575944237780995, '7', '董事长审批', 'role:1,role:3', '820,280|820,280', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_node` VALUES (1164598472893141010, 2, 1164575944237780995, '9', '结束2', NULL, '1240,280|1240,280', '1.0', '2023-10-19 16:18:33', '2023-10-19 16:18:33');

-- ----------------------------
-- Table structure for flow_skip
-- ----------------------------
DROP TABLE IF EXISTS `flow_skip`;
CREATE TABLE `flow_skip`  (
                              `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键id',
                              `definition_id` bigint(20) NOT NULL COMMENT '流程定义id',
                              `node_id` bigint(20) NOT NULL COMMENT '当前节点id',
                              `now_node_code` varchar(100) NOT NULL COMMENT '当前流程节点的编码',
                              `now_node_type` tinyint(1) NULL DEFAULT NULL COMMENT '当前节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                              `next_node_code` varchar(100) NOT NULL COMMENT '下一个流程节点的编码',
                              `next_node_type` tinyint(1) NULL DEFAULT NULL COMMENT '下一个节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                              `skip_type` varchar(40) NULL DEFAULT NULL COMMENT '跳转类型（PASS审批通过 REJECT驳回）',
                              `skip_condition` varchar(200) NULL DEFAULT NULL COMMENT '跳转条件',
                              `coordinate` varchar(100) NULL DEFAULT NULL COMMENT '坐标',
                              `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                              `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '结点跳转关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flow_skip
-- ----------------------------
INSERT INTO `flow_skip` VALUES (1164580198503550978, 1164575944237780992, 1164580198503550977, '1', 0, '2', 1, 'PASS', NULL, '140,280;230,280|185,280', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164580198503550980, 1164575944237780992, 1164580198503550979, '2', 1, '3', 1, 'PASS', NULL, '330,280;430,280|380,280', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164580198503550982, 1164575944237780992, 1164580198503550981, '3', 1, '4', 1, 'PASS', NULL, '530,280;650,280|590,280', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164580198503550984, 1164575944237780992, 1164580198503550983, '4', 1, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 1, 'PASS', NULL, '750,280;870,280|810,280', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164580198503550985, 1164575944237780992, 1164580198503550983, '4', 1, '2', 1, 'REJECT', NULL, '700,240;700,210;280,210;280,240|490,210', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164580198503550987, 1164575944237780992, 1164580198503550986, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 1, 'fa0fe17b-66d2-458d-b420-fec5cb14f73d', 2, 'PASS', NULL, '970,280;1100,280|1035,280', '2023-10-19 15:05:56', '2023-10-19 15:05:56');
INSERT INTO `flow_skip` VALUES (1164586942411706370, 1164575944237780993, 1164586942411706369, '1', 0, '2', 1, 'PASS', NULL, '160,300;250,300|205,300', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706372, 1164575944237780993, 1164586942411706371, '2', 1, '3', 1, 'PASS', NULL, '350,300;450,300|400,300', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706374, 1164575944237780993, 1164586942411706373, '3', 1, '50a177f6-d9a7-44e8-96d6-afc6d1362192', 3, 'PASS', NULL, '550,300;635,300|582,300', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706376, 1164575944237780993, 1164586942411706375, '50a177f6-d9a7-44e8-96d6-afc6d1362192', 3, '4', 1, 'PASS', NULL, '685,300;750,300;750,200;770,200|750,250', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706377, 1164575944237780993, 1164586942411706375, '50a177f6-d9a7-44e8-96d6-afc6d1362192', 3, '7', 1, 'PASS', NULL, '685,300;750,300;750,380;770,380|750,340', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706379, 1164575944237780993, 1164586942411706378, '4', 1, '6', 1, 'PASS', NULL, '870,200;990,200|930,200', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706381, 1164575944237780993, 1164586942411706380, '6', 1, '8', 2, 'PASS', NULL, '1090,200;1150,200;1150,300;1180,300|1150,250', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706382, 1164575944237780993, 1164586942411706380, '6', 1, '4', 1, 'REJECT', NULL, '1040,160;1040,130;820,130;820,160|930,130', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164586942411706385, 1164575944237780993, 1164586942411706384, '7', 1, '8', 2, 'PASS', NULL, '870,380;900,380;900,300;1180,300|1040,300', '2023-10-19 15:32:44', '2023-10-19 15:32:44');
INSERT INTO `flow_skip` VALUES (1164596864557912066, 1164575944237780994, 1164596864557912065, '1', 0, '2', 1, 'PASS', NULL, '160,180;230,180|195,180', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912068, 1164575944237780994, 1164596864557912067, '2', 1, '3', 1, 'PASS', NULL, '330,180;430,180|380,180', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912070, 1164575944237780994, 1164596864557912069, '3', 1, 'f06c0d62-3983-4503-ad1f-f581a89727e6', 4, 'PASS', NULL, '530,180;615,180|572,180', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912072, 1164575944237780994, 1164596864557912071, 'f06c0d62-3983-4503-ad1f-f581a89727e6', 4, '5', 1, 'PASS', NULL, '665,180;683,180;683,140;830,140|756,140', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912073, 1164575944237780994, 1164596864557912071, 'f06c0d62-3983-4503-ad1f-f581a89727e6', 4, '7', 1, 'PASS', NULL, '665,180;685,180;685,300;830,300|770,300', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912075, 1164575944237780994, 1164596864557912074, '5', 1, '6', 1, 'PASS', NULL, '930,140;1050,140|980,140', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912077, 1164575944237780994, 1164596864557912076, '6', 1, 'd7de884d-e86f-4483-be14-b4350d93a079', 4, 'PASS', NULL, '1101,180;1101,276|1101,228', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912079, 1164575944237780994, 1164596864557912078, 'd7de884d-e86f-4483-be14-b4350d93a079', 4, '43563e5c-42fb-4f46-936d-70f8727943bf', 1, 'PASS', NULL, '1102,323;1102,400|1102,371', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912081, 1164575944237780994, 1164596864557912080, '43563e5c-42fb-4f46-936d-70f8727943bf', 1, 'd34fb004-0bf5-4ad7-8e05-82200e6f9e78', 2, 'PASS', NULL, '1100,480;1100,580|1100,520', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912084, 1164575944237780994, 1164596864557912083, '7', 1, 'd7de884d-e86f-4483-be14-b4350d93a079', 4, 'PASS', NULL, '930,300;1075,300|992,300', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164596864557912085, 1164575944237780994, 1164596864557912083, '7', 1, '3', 1, 'REJECT', NULL, '880,340;880,360;480,360;480,220|680,360', '2023-10-19 16:12:10', '2023-10-19 16:12:10');
INSERT INTO `flow_skip` VALUES (1164598472893140994, 1164575944237780995, 1164598472893140993, '1', 0, '2', 1, 'PASS', NULL, '160,220;250,220|205,220', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893140996, 1164575944237780995, 1164598472893140995, '2', 1, '3', 1, 'PASS', NULL, '350,220;450,220|400,220', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893140998, 1164575944237780995, 1164598472893140997, '3', 1, 'e8d342f3-1353-415f-af62-c02f33a083bd', 4, 'PASS', NULL, '550,220;635,220|592,220', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141000, 1164575944237780995, 1164598472893140999, 'e8d342f3-1353-415f-af62-c02f33a083bd', 4, '5', 1, 'PASS', NULL, '685,220;716,220;716,120;770,120|716,170', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141001, 1164575944237780995, 1164598472893140999, 'e8d342f3-1353-415f-af62-c02f33a083bd', 4, '7', 1, 'PASS', NULL, '685,220;715,220;715,280;770,280|715,250', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141003, 1164575944237780995, 1164598472893141002, '5', 1, '6', 1, 'PASS', NULL, '870,120;990,120|930,120', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141005, 1164575944237780995, 1164598472893141004, '6', 1, '8', 2, 'PASS', NULL, '1090,120;1220,120|1155,120', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141008, 1164575944237780995, 1164598472893141007, '7', 1, '9', 2, 'PASS', NULL, '870,280;1220,280|1045,280', '2023-10-19 16:18:33', '2023-10-19 16:18:33');
INSERT INTO `flow_skip` VALUES (1164598472893141009, 1164575944237780995, 1164598472893141007, '7', 1, '3', 1, 'REJECT', NULL, '820,320;820,350;500,350;500,260|660,350', '2023-10-19 16:18:33', '2023-10-19 16:18:33');

-- ----------------------------
-- Table structure for flow_task
-- ----------------------------
DROP TABLE IF EXISTS `flow_task`;
CREATE TABLE `flow_task`  (
                              `id` bigint(20) NOT NULL COMMENT '主键id',
                              `definition_id` bigint(20) NOT NULL COMMENT '对应flow_definition表的id',
                              `instance_id` bigint(20) NOT NULL COMMENT '对应flow_instance表的id',
                              `tenant_id` bigint(20) NULL DEFAULT NULL COMMENT '租户id',
                              `node_code` varchar(100) NOT NULL COMMENT '节点编码',
                              `node_name` varchar(100) NULL DEFAULT NULL COMMENT '节点名称',
                              `node_type` tinyint(1) NOT NULL COMMENT '节点类型（0开始节点 1中间节点 2结束节点 3互斥网关 4并行网关）',
                              `permission_flag` varchar(200) NULL DEFAULT NULL COMMENT '权限标识（权限类型:权限标识，可以多个，如role:1,role:2)',
                              `flow_status` tinyint(1) NOT NULL COMMENT '流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）',
                              `approver` varchar(40) NULL DEFAULT NULL COMMENT '审批者',
                              `assignee` varchar(40) NULL DEFAULT NULL COMMENT '转办人',
                              `gateway_node` varchar(40) NULL DEFAULT NULL COMMENT '所属并行网关节点编码',
                              `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                              `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '待办任务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flow_task
-- ----------------------------
INSERT INTO `flow_task` VALUES (1164581991409127424, 1164575944237780992, 1164581933066358784, 103, '2', '待提交', 1, 'role:1,role:2', 9, '1', NULL, NULL, '2023-10-19 15:13:04', '2023-10-19 15:13:04');
INSERT INTO `flow_task` VALUES (1164587342531530753, 1164575944237780993, 1164587264437784576, 103, '7', '董事长审批', 1, 'role:1,role:3', 1, '1', NULL, NULL, '2023-10-19 15:34:19', '2023-10-19 15:34:19');
INSERT INTO `flow_task` VALUES (1164588237541478400, 1164575944237780993, 1164587264437784576, 103, '4', '大组长审批', 1, 'role:1,role:3', 9, '1', NULL, NULL, '2023-10-19 15:37:53', '2023-10-19 15:37:53');
INSERT INTO `flow_task` VALUES (1164597063250481152, 1164575944237780994, 1164597013522812928, 103, '5', '大组长审批', 1, 'role:1,role:3', 1, '1', NULL, NULL, '2023-10-19 16:12:57', '2023-10-19 16:12:57');
INSERT INTO `flow_task` VALUES (1164597063250481153, 1164575944237780994, 1164597013522812928, 103, '7', 'hr审批', 1, 'role:1,role:3', 1, '1', NULL, NULL, '2023-10-19 16:12:57', '2023-10-19 16:12:57');
INSERT INTO `flow_task` VALUES (1164599698347134976, 1164575944237780995, 1164599637374537728, 103, '5', '大组长审批', 1, 'role:1,role:3', 1, '1', NULL, NULL, '2023-10-19 16:23:25', '2023-10-19 16:23:25');
INSERT INTO `flow_task` VALUES (1164599698347134977, 1164575944237780995, 1164599637374537728, 103, '7', '董事长审批', 1, 'role:1,role:3', 1, '1', NULL, NULL, '2023-10-19 16:23:25', '2023-10-19 16:23:25');

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
                              `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
                              `table_name` varchar(200) NULL DEFAULT '' COMMENT '表名称',
                              `table_comment` varchar(500) NULL DEFAULT '' COMMENT '表描述',
                              `sub_table_name` varchar(64) NULL DEFAULT NULL COMMENT '关联子表的表名',
                              `sub_table_fk_name` varchar(64) NULL DEFAULT NULL COMMENT '子表关联的外键名',
                              `class_name` varchar(100) NULL DEFAULT '' COMMENT '实体类名称',
                              `tpl_category` varchar(200) NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
                              `package_name` varchar(100) NULL DEFAULT NULL COMMENT '生成包路径',
                              `module_name` varchar(30) NULL DEFAULT NULL COMMENT '生成模块名',
                              `business_name` varchar(30) NULL DEFAULT NULL COMMENT '生成业务名',
                              `function_name` varchar(50) NULL DEFAULT NULL COMMENT '生成功能名',
                              `function_author` varchar(50) NULL DEFAULT NULL COMMENT '生成功能作者',
                              `gen_type` char(1) NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
                              `two_column` varchar(10) NULL DEFAULT NULL COMMENT '是否显示两列',
                              `swagger_enable` varchar(10) NULL DEFAULT NULL COMMENT '是否生成swagger',
                              `export_enable` varchar(10) NULL DEFAULT NULL COMMENT '是否导出',
                              `gen_path` varchar(200) NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
                              `options` varchar(1000) NULL DEFAULT NULL COMMENT '其它生成选项',
                              `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                              `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                              `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                              `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                              `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                              PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (2, 'test_tree', '测试树表', '', '', 'TestTree', 'tree', 'com.hh.test', 'test', 'tree', '测试树', 'hh', '0', 'Y', NULL, NULL, '/', '{\"treeCode\":\"id\",\"treeName\":\"tree_name\",\"treeParentCode\":\"parent_id\",\"parentMenuId\":\"1061\"}', 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39', NULL);
INSERT INTO `gen_table` VALUES (8, 'test_leave', 'OA 请假申请表', NULL, NULL, 'TestLeave', 'crud', 'com.hh.test', 'test', 'leave', 'OA 请假申请', 'hh', '0', NULL, NULL, NULL, '/', '{\"parentMenuId\":\"1061\"}', 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16', NULL);
INSERT INTO `gen_table` VALUES (9, 'test_mater', '主子表演示', 'test_sub', 'legal_id', 'TestMater', 'sub', 'com.hh.test', 'test', 'mater', '主子演示', 'hh', '0', 'Y', 'N', 'Y', '/', '{\"parentMenuId\":\"1061\"}', 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31', NULL);
INSERT INTO `gen_table` VALUES (17, 'test_sub', '子表', NULL, NULL, 'TestSub', 'crud', 'com.hh.test', 'test', 'sub', '子', 'hh', '0', 'Y', 'N', NULL, '/', NULL, 'admin', '2023-04-08 06:40:21', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (20, 'flow_definition', '流程定义表', '', '', 'FlowDefinition', 'crud', 'com.hh.flow', 'flow', 'definition', '流程定义', 'hh', '0', 'N', 'N', 'N', '/', '{\"parentMenuId\":\"1106\"}', 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01', NULL);
INSERT INTO `gen_table` VALUES (21, 'flow_node', '流程结点表', 'flow_skip', 'node_id', 'FlowNode', 'sub', 'com.hh.flow', 'flow', 'node', '流程结点', 'hh', '0', 'Y', 'N', 'N', '/', '{\"parentMenuId\":\"1106\"}', 'admin', '2023-04-12 12:33:57', '', '2023-04-14 12:43:57', NULL);
INSERT INTO `gen_table` VALUES (22, 'flow_skip', '结点跳转关联表', NULL, NULL, 'FlowSkip', 'crud', 'com.hh.flow', 'test', 'flow', '结点跳转关联', 'hh', '0', 'Y', 'N', 'N', '/', '{}', 'admin', '2023-04-14 12:43:06', '', '2023-04-14 12:43:29', NULL);
INSERT INTO `gen_table` VALUES (23, 'flow_instance', '流程实例表', NULL, NULL, 'FlowInstance', 'crud', 'com.hh.flow', 'flow', 'instance', '流程实例', 'hh', '0', 'N', 'N', 'N', '/', '{\"parentMenuId\":\"1106\"}', 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04', NULL);
INSERT INTO `gen_table` VALUES (26, 'test_common', '常规表演示', NULL, NULL, 'TestCommon', 'crud', 'com.hh.test', 'test', 'common', '常规演示', 'hh', '0', 'Y', 'N', 'Y', '/', '{}', 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57', NULL);
INSERT INTO `gen_table` VALUES (27, 'flow_his_task', '历史任务记录表', NULL, NULL, 'FlowHisTask', 'crud', 'com.hh.test', 'test', 'task', '历史任务记录', 'hh', '0', 'Y', 'N', 'Y', '/', '{}', 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30', NULL);
INSERT INTO `gen_table` VALUES (28, 'report', '报表', NULL, NULL, 'Report', 'crud', 'com.hh.test', 'test', 'report', '报表', 'hh', '0', 'Y', 'N', 'Y', '/', '{}', 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
                                     `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
                                     `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
                                     `column_name` varchar(200) NULL DEFAULT NULL COMMENT '列名称',
                                     `column_comment` varchar(500) NULL DEFAULT NULL COMMENT '列描述',
                                     `column_type` varchar(100) NULL DEFAULT NULL COMMENT '列类型',
                                     `java_type` varchar(500) NULL DEFAULT NULL COMMENT 'JAVA类型',
                                     `java_field` varchar(200) NULL DEFAULT NULL COMMENT 'JAVA字段名',
                                     `is_pk` char(1) NULL DEFAULT NULL COMMENT '是否主键（1是）',
                                     `is_increment` char(1) NULL DEFAULT NULL COMMENT '是否自增（1是）',
                                     `is_required` char(1) NULL DEFAULT NULL COMMENT '是否必填（1是）',
                                     `is_insert` char(1) NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
                                     `is_edit` char(1) NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
                                     `is_list` char(1) NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
                                     `is_query` char(1) NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
                                     `query_type` varchar(200) NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
                                     `html_type` varchar(200) NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
                                     `dict_type` varchar(200) NULL DEFAULT '' COMMENT '字典类型',
                                     `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
                                     `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                                     `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                     `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                                     `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                     PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 351 COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (19, 2, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (20, 2, 'parent_id', '父id', 'int(11)', 'Long', 'parentId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (21, 2, 'tree_name', '值', 'varchar(255)', 'String', 'treeName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (22, 2, 'version', '版本', 'int(11)', 'Long', 'version', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (23, 2, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (24, 2, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (25, 2, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (26, 2, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (27, 2, 'del_flag', '删除标志', 'int(11)', 'Long', 'delFlag', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2023-03-23 23:26:34', '', '2023-04-07 21:24:39');
INSERT INTO `gen_table_column` VALUES (92, 8, 'id', '主键', 'bigint(20) unsigned', 'Long', 'id', '1', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (94, 8, 'type', '请假类型', 'tinyint(4)', 'Integer', 'type', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'leave_type', 2, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (95, 8, 'reason', '请假原因', 'varchar(200)', 'String', 'reason', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'textarea', '', 3, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (96, 8, 'start_time', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'datetime', '', 4, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (97, 8, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'datetime', '', 5, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (98, 8, 'day', '请假天数', 'tinyint(4)', 'Integer', 'day', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (101, 8, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '0', '0', '1', '1', 'EQ', 'input', '', 9, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (102, 8, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', '1', 'BETWEEN', 'datetime', '', 10, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (103, 8, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 11, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (104, 8, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2023-04-01 23:13:51', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (107, 8, 'instance_id', '流程实例的编号', 'varchar(64)', 'String', 'instanceId', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 7, '', '2023-04-01 23:19:57', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (108, 8, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 13, '', '2023-04-01 23:21:27', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (109, 8, 'flow_status', '流程状态', 'tinyint(1)', 'Integer', 'flowStatus', '0', '0', NULL, '0', '0', '1', '1', 'EQ', 'select', 'leave_status', 8, '', '2023-04-01 23:27:17', '', '2023-04-02 00:30:16');
INSERT INTO `gen_table_column` VALUES (110, 9, 'id', '事务所id', 'bigint(20)', 'Long', 'id', '1', '1', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (111, 9, 'law_firm_name', '律师所名称', 'varchar(30)', 'String', 'lawFirmName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (112, 9, 'address', '地址', 'varchar(255)', 'String', 'address', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (113, 9, 'file_id', 'logo图片id', 'varchar(255)', 'String', 'fileId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'imageUpload', '', 4, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (114, 9, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (115, 9, 'state', '状态', 'tinyint(2)', 'Integer', 'state', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'select', 'leave_status', 6, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (116, 9, 'publish_time', '发布时间', 'datetime', 'Date', 'publishTime', '0', '0', NULL, '1', '1', '1', '1', 'BETWEEN', 'datetime', '', 7, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (117, 9, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '0', NULL, '1', NULL, 'EQ', 'input', '', 8, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (118, 9, 'create_time', '创建时间/提交时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '0', NULL, '1', NULL, 'EQ', 'datetime', '', 9, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (119, 9, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (120, 9, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2023-04-07 12:29:53', '', '2023-05-03 22:15:31');
INSERT INTO `gen_table_column` VALUES (203, 17, 'id', '律师id', 'bigint(20)', 'Long', 'id', '1', '1', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (204, 17, 'legal_id', '事务所id', 'bigint(20)', 'Long', 'legalId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (205, 17, 'lawyer_name', '律师名称', 'varchar(30)', 'String', 'lawyerName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (206, 17, 'phone', '联系电话', 'bigint(20)', 'Long', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (207, 17, 'brief_introduction', '简介', 'varchar(255)', 'String', 'briefIntroduction', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (208, 17, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (209, 17, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (210, 17, 'create_time', '创建时间/提交时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (211, 17, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (212, 17, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2023-04-08 06:40:21', '', NULL);
INSERT INTO `gen_table_column` VALUES (241, 20, 'id', '主键id', 'bigint(20) unsigned', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (242, 20, 'flow_code', '流程编码', 'varchar(40)', 'String', 'flowCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (243, 20, 'flow_name', '流程名称', 'varchar(100)', 'String', 'flowName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (244, 20, 'version', '流程版本', 'varchar(20)', 'String', 'version', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (245, 20, 'is_publish', '是否发布（0未发布 1已发布 9失效）', 'tinyint(1)', 'Integer', 'isPublish', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'is_publish', 5, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (246, 20, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, '1', '0', 'EQ', 'input', '', 8, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (247, 20, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, '1', '0', 'EQ', 'datetime', '', 9, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (248, 20, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (249, 20, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (250, 20, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2023-04-11 11:00:03', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (251, 21, 'id', '主键id', 'bigint(20) unsigned', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (252, 21, 'node_type', '结点类型（0开始结点 1中间结点 2结束结点）', 'tinyint(1)', 'Integer', 'nodeType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'node_type', 2, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (253, 21, 'definition_id', '流程定义id', 'bigint(20)', 'Long', 'definitionId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'inputNumber', '', 3, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (254, 21, 'node_name', '流程结点名称', 'varchar(100)', 'String', 'nodeName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (255, 21, 'node_code', '流程结点编码', 'varchar(40)', 'String', 'nodeCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (256, 21, 'version', '版本', 'varchar(20)', 'String', 'version', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (257, 21, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (258, 21, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (259, 21, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (260, 21, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (261, 21, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 13, 'admin', '2023-04-12 12:33:57', '', '2023-05-03 23:03:30');
INSERT INTO `gen_table_column` VALUES (262, 22, 'id', '主键id', 'bigint(20) unsigned', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (263, 22, 'definition_id', '流程定义id', 'bigint(20)', 'Long', 'definitionId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'inputNumber', '', 2, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (264, 22, 'node_id', '当前结点id', 'bigint(20)', 'Long', 'nodeId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'inputNumber', '', 3, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (265, 22, 'now_node_code', '当前流程结点的编码', 'varchar(40)', 'String', 'nowNodeCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (266, 22, 'next_node_code', '下一个流程结点的编码', 'varchar(40)', 'String', 'nextNodeCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (267, 22, 'condition_value', '跳转条件', 'varchar(40)', 'String', 'conditionValue', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (268, 22, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (269, 22, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (270, 22, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (271, 22, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (272, 22, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2023-04-14 12:43:06', '', '2023-04-14 13:02:31');
INSERT INTO `gen_table_column` VALUES (273, 20, 'from_custom', '审批表单是否自定义（Y是 2否）', 'char(1)', 'String', 'fromCustom', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', 'sys_yes_no', 6, '', '2023-04-18 10:52:57', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (274, 20, 'from_path', '审批表单是否自定义（Y是 2否）', 'varchar(100)', 'String', 'fromPath', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 7, '', '2023-04-18 10:52:57', '', '2023-04-18 11:13:01');
INSERT INTO `gen_table_column` VALUES (275, 23, 'id', '主键id', 'bigint(20)', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (276, 23, 'business_id', '业务id', 'varchar(40)', 'String', 'businessId', '0', '0', '1', '0', '0', '0', '0', 'EQ', 'input', '', 2, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (277, 23, 'node_code', '结点编码', 'varchar(40)', 'String', 'nodeCode', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 3, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (278, 23, 'node_name', '结点名称', 'varchar(100)', 'String', 'nodeName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (279, 23, 'flow_status', '流程状态（0开始 1执行中 2结束）', 'tinyint(1)', 'Integer', 'flowStatus', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'node_type', 5, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (280, 23, 'flow_version', '流程版本', 'varchar(20)', 'String', 'flowVersion', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (281, 23, 'user_code', '流程创建者编码', 'varchar(40)', 'String', 'userCode', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 7, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (282, 23, 'user_name', '流程创建者', 'varchar(100)', 'String', 'userName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (283, 23, 'definition_id', '对应flow_definition表的id', 'bigint(20)', 'Long', 'definitionId', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'inputNumber', '', 9, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (284, 23, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, '1', '1', 'EQ', 'input', '', 10, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (285, 23, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (286, 23, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (287, 23, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (288, 23, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2023-04-18 13:38:28', '', '2023-04-22 11:27:04');
INSERT INTO `gen_table_column` VALUES (304, 21, 'role_code', '角色编码(该结点能被哪些角色审核)', 'varchar(40)', 'String', 'roleCode', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, '', '2023-05-03 23:03:30', '', NULL);
INSERT INTO `gen_table_column` VALUES (305, 21, 'role_name', '角色名称', 'varchar(100)', 'String', 'roleName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 7, '', '2023-05-03 23:03:30', '', NULL);
INSERT INTO `gen_table_column` VALUES (310, 26, 'id', '主键id', 'bigint(20)', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (311, 26, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (312, 26, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 3, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (313, 26, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 4, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (314, 26, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (315, 26, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (316, 26, 'title', '标题', 'varchar(64)', 'String', 'title', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (317, 26, 'level', '级别（取数据字典）', 'bigint(20)', 'Long', 'level', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'inputNumber', '', 8, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (318, 26, 'send_doc_no', '发文字号', 'varchar(64)', 'String', 'sendDocNo', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (319, 26, 'send_doc_unit', '发文单位', 'varchar(64)', 'String', 'sendDocUnit', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (320, 26, 'publish_time', '发布时间', 'date', 'Date', 'publishTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (321, 26, 'deadline', '截至日期', 'datetime', 'Date', 'deadline', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (322, 26, 'label', '标签', 'longtext', 'String', 'label', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 13, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (323, 26, 'content', '文章内容', 'longtext', 'String', 'content', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'editor', '', 14, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (324, 26, 'money', '金额', 'decimal(18,2)', 'BigDecimal', 'money', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'inputNumber', '', 15, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (325, 26, 'views', '阅读次数', 'bigint(20)', 'Long', 'views', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'inputNumber', '', 16, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (326, 26, 'newfileId', '附件', 'varchar(200)', 'String', 'newfileId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'fileUpload', '', 17, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (327, 26, 'imageId', '图片', 'varchar(200)', 'String', 'imageId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2023-05-05 16:16:39', '', '2023-06-04 23:34:57');
INSERT INTO `gen_table_column` VALUES (328, 27, 'id', '主键id', 'bigint(40) unsigned', 'Long', 'id', '1', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (329, 27, 'definition_id', '对应flow_definition表的id', 'bigint(20)', 'Long', 'definitionId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'inputNumber', '', 2, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (330, 27, 'instance_id', '流程实例表id', 'bigint(20)', 'Long', 'instanceId', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'inputNumber', '', 3, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (331, 27, 'node_from', '开始结点编码', 'varchar(40)', 'String', 'nodeFrom', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 4, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (332, 27, 'node_from_name', '开始结点名称', 'varchar(100)', 'String', 'nodeFromName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (333, 27, 'node_type', '开始结点类型（0开始结点 1中间结点 2结束结点）', 'tinyint(1)', 'Integer', 'nodeType', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'select', '', 6, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (334, 27, 'node_to', '目标结点编码', 'varchar(40)', 'String', 'nodeTo', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 7, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (335, 27, 'node_to_name', '结束结点名称', 'varchar(100)', 'String', 'nodeToName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (336, 27, 'user_code', '账号编码(只记录该流程审核时用的账户)', 'varchar(40)', 'String', 'userCode', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 9, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (337, 27, 'user_name', '账号名称', 'varchar(100)', 'String', 'userName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 10, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (338, 27, 'flow_status', '流程状态', 'tinyint(1)', 'Integer', 'flowStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'flow_status', 11, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (339, 27, 'message', '审批意见', 'varchar(500)', 'String', 'message', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 12, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (340, 27, 'condition_value', '跳转条件', 'varchar(40)', 'String', 'conditionValue', '0', '0', NULL, '0', '0', '0', '0', 'EQ', 'input', '', 13, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (341, 27, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 14, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (342, 27, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 15, 'admin', '2023-06-01 13:16:27', '', '2023-06-01 13:21:30');
INSERT INTO `gen_table_column` VALUES (343, 28, 'id', NULL, 'int(20)', 'Long', 'id', '1', '1', NULL, NULL, NULL, NULL, NULL, 'EQ', 'inputNumber', '', 1, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (344, 28, 'time', NULL, 'varchar(255)', 'String', 'time', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (345, 28, 'report_time', NULL, 'datetime', 'Date', 'reportTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 3, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (346, 28, 'user_id', NULL, 'int(20)', 'Long', 'userId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'inputNumber', '', 4, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (347, 28, 'text', NULL, 'text', 'String', 'text', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 5, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (348, 28, 'blocker', NULL, 'varchar(255)', 'String', 'blocker', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (349, 28, 'plan', NULL, 'varchar(255)', 'String', 'plan', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');
INSERT INTO `gen_table_column` VALUES (350, 28, 'is_sent', NULL, 'tinyint(1)', 'Integer', 'isSent', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'inputNumber', '', 8, 'admin', '2023-08-14 12:08:59', '', '2023-08-14 14:41:24');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
                                       `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                       `trigger_name` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                       `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                       `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
                                       PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                       CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB COMMENT = 'Blob类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
                                   `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                   `calendar_name` varchar(200) NOT NULL COMMENT '日历名称',
                                   `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
                                   PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
                                       `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                       `trigger_name` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                       `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                       `cron_expression` varchar(200) NOT NULL COMMENT 'cron表达式',
                                       `time_zone_id` varchar(80) NULL DEFAULT NULL COMMENT '时区',
                                       PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                       CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB COMMENT = 'Cron类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------
INSERT INTO `qrtz_cron_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', '0/1 * * * * ?', 'Asia/Shanghai');
INSERT INTO `qrtz_cron_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', '0/15 * * * * ?', 'Asia/Shanghai');
INSERT INTO `qrtz_cron_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', '0/20 * * * * ?', 'Asia/Shanghai');

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
                                        `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                        `entry_id` varchar(95) NOT NULL COMMENT '调度器实例id',
                                        `trigger_name` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                        `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                        `instance_name` varchar(200) NOT NULL COMMENT '调度器实例名',
                                        `fired_time` bigint(13) NOT NULL COMMENT '触发的时间',
                                        `sched_time` bigint(13) NOT NULL COMMENT '定时器制定的时间',
                                        `priority` int(11) NOT NULL COMMENT '优先级',
                                        `state` varchar(16) NOT NULL COMMENT '状态',
                                        `job_name` varchar(200) NULL DEFAULT NULL COMMENT '任务名称',
                                        `job_group` varchar(200) NULL DEFAULT NULL COMMENT '任务组名',
                                        `is_nonconcurrent` varchar(1) NULL DEFAULT NULL COMMENT '是否并发',
                                        `requests_recovery` varchar(1) NULL DEFAULT NULL COMMENT '是否接受恢复执行',
                                        PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
                                     `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                     `job_name` varchar(200) NOT NULL COMMENT '任务名称',
                                     `job_group` varchar(200) NOT NULL COMMENT '任务组名',
                                     `description` varchar(250) NULL DEFAULT NULL COMMENT '相关介绍',
                                     `job_class_name` varchar(250) NOT NULL COMMENT '执行任务类名称',
                                     `is_durable` varchar(1) NOT NULL COMMENT '是否持久化',
                                     `is_nonconcurrent` varchar(1) NOT NULL COMMENT '是否并发',
                                     `is_update_data` varchar(1) NOT NULL COMMENT '是否更新数据',
                                     `requests_recovery` varchar(1) NOT NULL COMMENT '是否接受恢复执行',
                                     `job_data` blob NULL COMMENT '存放持久化job对象',
                                     PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------
INSERT INTO `qrtz_job_details` VALUES ('HhScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', NULL, 'com.hh.quartz.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001B636F6D2E68682E71756172747A2E646F6D61696E2E5379734A6F6200000000000000010200094C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000672656D61726B71007E00094C000673746174757371007E000978720024636F6D2E68682E636F6D6D6F6E2E636F72652E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0002696471007E000A4C0006706172616D7371007E00034C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B5974190300007870770800000186E8DB5A187870707070707400013174000D302F31202A202A202A202A203F74001168685461736B2E72794E6F506172616D7374000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000001740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E697A0E58F82EFBC8974000131740000740001317800);
INSERT INTO `qrtz_job_details` VALUES ('HhScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', NULL, 'com.hh.quartz.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001B636F6D2E68682E71756172747A2E646F6D61696E2E5379734A6F6200000000000000010200094C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000672656D61726B71007E00094C000673746174757371007E000978720024636F6D2E68682E636F6D6D6F6E2E636F72652E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0002696471007E000A4C0006706172616D7371007E00034C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B5974190300007870770800000186E8DB5A187870707070707400013174000E302F3135202A202A202A202A203F74001568685461736B2E7279506172616D7328276868272974000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000002740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E69C89E58F82EFBC8974000133740000740001317800);
INSERT INTO `qrtz_job_details` VALUES ('HhScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', NULL, 'com.hh.quartz.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001B636F6D2E68682E71756172747A2E646F6D61696E2E5379734A6F6200000000000000010200094C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000672656D61726B71007E00094C000673746174757371007E000978720024636F6D2E68682E636F6D6D6F6E2E636F72652E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0002696471007E000A4C0006706172616D7371007E00034C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B5974190300007870770800000186E8DB5A187870707070707400013174000E302F3230202A202A202A202A203F74003868685461736B2E72794D756C7469706C65506172616D7328276868272C20747275652C20323030304C2C203331362E3530442C203130302974000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000003740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E5A49AE58F82EFBC8974000133740000740001317800);

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
                               `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                               `lock_name` varchar(40) NOT NULL COMMENT '悲观锁名称',
                               PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------
INSERT INTO `qrtz_locks` VALUES ('HhScheduler', 'STATE_ACCESS');
INSERT INTO `qrtz_locks` VALUES ('HhScheduler', 'TRIGGER_ACCESS');

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
                                             `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                             `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                             PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
                                         `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                         `instance_name` varchar(200) NOT NULL COMMENT '实例名称',
                                         `last_checkin_time` bigint(13) NOT NULL COMMENT '上次检查时间',
                                         `checkin_interval` bigint(13) NOT NULL COMMENT '检查间隔时间',
                                         PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------
INSERT INTO `qrtz_scheduler_state` VALUES ('HhScheduler', 'minliuhua1693537803303', 1693537926785, 15000);

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
                                         `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                         `trigger_name` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                         `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                         `repeat_count` bigint(7) NOT NULL COMMENT '重复的次数统计',
                                         `repeat_interval` bigint(12) NOT NULL COMMENT '重复的间隔时间',
                                         `times_triggered` bigint(10) NOT NULL COMMENT '已经触发的次数',
                                         PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                         CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB COMMENT = '简单触发器的信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
                                          `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                          `trigger_name` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                          `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                          `str_prop_1` varchar(512) NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
                                          `str_prop_2` varchar(512) NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
                                          `str_prop_3` varchar(512) NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
                                          `int_prop_1` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
                                          `int_prop_2` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
                                          `long_prop_1` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
                                          `long_prop_2` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
                                          `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
                                          `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
                                          `bool_prop_1` varchar(1) NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
                                          `bool_prop_2` varchar(1) NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
                                          PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                          CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB COMMENT = '同步机制的行锁表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
                                  `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
                                  `trigger_name` varchar(200) NOT NULL COMMENT '触发器的名字',
                                  `trigger_group` varchar(200) NOT NULL COMMENT '触发器所属组的名字',
                                  `job_name` varchar(200) NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
                                  `job_group` varchar(200) NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
                                  `description` varchar(250) NULL DEFAULT NULL COMMENT '相关介绍',
                                  `next_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
                                  `prev_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
                                  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
                                  `trigger_state` varchar(16) NOT NULL COMMENT '触发器状态',
                                  `trigger_type` varchar(8) NOT NULL COMMENT '触发器的类型',
                                  `start_time` bigint(13) NOT NULL COMMENT '开始时间',
                                  `end_time` bigint(13) NULL DEFAULT NULL COMMENT '结束时间',
                                  `calendar_name` varchar(200) NULL DEFAULT NULL COMMENT '日程表名称',
                                  `misfire_instr` smallint(2) NULL DEFAULT NULL COMMENT '补偿执行的策略',
                                  `job_data` blob NULL COMMENT '存放持久化job对象',
                                  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                  INDEX `sched_name`(`sched_name`, `job_name`, `job_group`) USING BTREE,
                                  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB COMMENT = '触发器详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------
INSERT INTO `qrtz_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', 'TASK_CLASS_NAME1', 'DEFAULT', NULL, 1693537803000, -1, 5, 'PAUSED', 'CRON', 1693537803000, 0, NULL, -1, '');
INSERT INTO `qrtz_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', 'TASK_CLASS_NAME2', 'DEFAULT', NULL, 1693537815000, -1, 5, 'PAUSED', 'CRON', 1693537803000, 0, NULL, 2, '');
INSERT INTO `qrtz_triggers` VALUES ('HhScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', 'TASK_CLASS_NAME3', 'DEFAULT', NULL, 1693537820000, -1, 5, 'PAUSED', 'CRON', 1693537803000, 0, NULL, 2, '');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
                               `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
                               `config_name` varchar(100) NULL DEFAULT '' COMMENT '参数名称',
                               `config_key` varchar(100) NULL DEFAULT '' COMMENT '参数键名',
                               `config_value` varchar(500) NULL DEFAULT '' COMMENT '参数键值',
                               `config_type` char(1) NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
                               `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                               `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                               `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2023-03-16 13:18:55', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
                             `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
                             `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
                             `ancestors` varchar(50) NULL DEFAULT '' COMMENT '祖级列表',
                             `dept_name` varchar(30) NULL DEFAULT '' COMMENT '部门名称',
                             `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
                             `leader` varchar(20) NULL DEFAULT NULL COMMENT '负责人',
                             `phone` varchar(11) NULL DEFAULT NULL COMMENT '联系电话',
                             `email` varchar(50) NULL DEFAULT NULL COMMENT '邮箱',
                             `status` char(1) NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
                             `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', 'A科技', 0, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', 'admin', '2023-06-12 08:54:22');
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
                                  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
                                  `dict_sort` int(4) NULL DEFAULT 0 COMMENT '字典排序',
                                  `dict_label` varchar(100) NULL DEFAULT '' COMMENT '字典标签',
                                  `dict_value` varchar(100) NULL DEFAULT '' COMMENT '字典键值',
                                  `dict_type` varchar(100) NULL DEFAULT '' COMMENT '字典类型',
                                  `css_class` varchar(100) NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
                                  `list_class` varchar(100) NULL DEFAULT NULL COMMENT '表格回显样式',
                                  `is_default` char(1) NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
                                  `status` char(1) NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
                                  `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                                  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                  `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                                  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 51 COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2023-03-16 13:18:55', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (30, 0, '串行1', '0', 'leave_type', NULL, 'default', 'N', '0', 'admin', '2023-04-01 23:32:40', 'admin', '2023-09-12 15:42:16', NULL);
INSERT INTO `sys_dict_data` VALUES (31, 1, '串行2', '1', 'leave_type', NULL, 'default', 'N', '0', 'admin', '2023-04-01 23:33:14', 'admin', '2023-09-12 15:42:24', NULL);
INSERT INTO `sys_dict_data` VALUES (32, 0, '待审批', '0', 'leave_status', NULL, 'default', 'N', '0', 'admin', '2023-04-01 23:38:43', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (33, 1, '审批中', '1', 'leave_status', NULL, 'default', 'N', '0', 'admin', '2023-04-01 23:38:56', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (34, 2, '审批结束', '2', 'leave_status', NULL, 'default', 'N', '0', 'admin', '2023-04-01 23:39:09', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (35, 0, '未发布', '0', 'is_publish', NULL, 'default', 'N', '0', 'admin', '2023-04-11 11:09:04', 'admin', '2023-04-11 13:26:51', '未发布');
INSERT INTO `sys_dict_data` VALUES (36, 1, '已发布', '1', 'is_publish', NULL, 'default', 'N', '0', 'admin', '2023-04-11 11:09:13', 'admin', '2023-04-11 13:27:02', '已发布');
INSERT INTO `sys_dict_data` VALUES (37, 9, '已失效', '9', 'is_publish', '9', 'default', 'N', '0', 'admin', '2023-04-11 13:26:32', 'admin', '2023-04-14 18:23:05', '失效');
INSERT INTO `sys_dict_data` VALUES (38, 0, '开始节点', '0', 'node_type', NULL, 'default', 'N', '0', 'admin', '2023-04-12 12:46:56', 'admin', '2023-10-09 11:44:44', '开始节点');
INSERT INTO `sys_dict_data` VALUES (39, 1, '中间节点', '1', 'node_type', NULL, 'default', 'N', '0', 'admin', '2023-04-12 12:47:05', 'admin', '2023-10-09 11:44:49', '中间节点');
INSERT INTO `sys_dict_data` VALUES (40, 2, '结束节点', '2', 'node_type', NULL, 'default', 'N', '0', 'admin', '2023-04-12 12:47:18', 'admin', '2023-10-09 11:44:54', '结束节点');
INSERT INTO `sys_dict_data` VALUES (41, 0, '待提交', '0', 'flow_status', NULL, 'info', 'N', '0', 'admin', '2023-05-07 00:48:15', 'admin', '2023-05-07 00:50:24', '待提交');
INSERT INTO `sys_dict_data` VALUES (42, 1, '审批中', '1', 'flow_status', NULL, 'primary', 'N', '0', 'admin', '2023-05-07 00:49:27', 'admin', '2023-05-07 00:50:33', '审批中');
INSERT INTO `sys_dict_data` VALUES (43, 8, '已完成', '8', 'flow_status', NULL, 'success', 'N', '0', 'admin', '2023-05-07 00:49:59', 'admin', '2023-09-04 00:28:38', '已完成');
INSERT INTO `sys_dict_data` VALUES (44, 9, '驳回', '9', 'flow_status', NULL, 'warning', 'N', '0', 'admin', '2023-05-07 00:50:56', '', NULL, '驳回');
INSERT INTO `sys_dict_data` VALUES (45, 2, '审批通过', '2', 'flow_status', NULL, 'primary', 'N', '0', 'admin', '2023-09-04 00:29:04', 'admin', '2023-09-18 14:53:17', '审批通过');
INSERT INTO `sys_dict_data` VALUES (46, 2, '并行1', '2', 'leave_type', NULL, 'default', 'N', '0', 'admin', '2023-09-13 00:17:44', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (47, 3, '互斥网关', '3', 'node_type', NULL, 'default', 'N', '0', 'admin', '2023-09-13 15:25:40', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (48, 4, '并行网关', '4', 'node_type', NULL, 'default', 'N', '0', 'admin', '2023-09-13 15:25:59', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (49, 3, '并行2', '3', 'leave_type', NULL, 'default', 'N', '0', 'admin', '2023-09-13 15:34:39', 'admin', '2023-09-13 15:34:48', NULL);
INSERT INTO `sys_dict_data` VALUES (50, 10, '失效', '10', 'flow_status', NULL, 'info', 'N', '0', 'admin', '2023-09-20 11:24:32', 'admin', '2023-09-20 11:25:51', '失效');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
                                  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
                                  `dict_name` varchar(100) NULL DEFAULT '' COMMENT '字典名称',
                                  `dict_type` varchar(100) NULL DEFAULT '' COMMENT '字典类型',
                                  `status` char(1) NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
                                  `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                                  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                  `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                                  PRIMARY KEY (`dict_id`) USING BTREE,
                                  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2023-03-16 13:18:54', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (11, '请假类型', 'leave_type', '0', 'admin', '2023-04-01 23:32:00', 'admin', '2023-04-11 11:07:24', '请假类型列表');
INSERT INTO `sys_dict_type` VALUES (12, '请假状态', 'leave_status', '0', 'admin', '2023-04-01 23:35:00', 'admin', '2023-04-11 11:07:18', '请假状态列表');
INSERT INTO `sys_dict_type` VALUES (13, '是否发布', 'is_publish', '0', 'admin', '2023-04-11 11:08:03', 'admin', '2023-04-14 18:23:14', '是否开启流程列表');
INSERT INTO `sys_dict_type` VALUES (14, '节点类型', 'node_type', '0', 'admin', '2023-04-12 12:46:44', 'admin', '2023-10-09 11:44:27', '结点类型');
INSERT INTO `sys_dict_type` VALUES (15, '流程状态', 'flow_status', '0', 'admin', '2023-05-07 00:47:03', 'admin', '2023-05-07 00:47:38', '流程状态');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
                            `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
                            `job_name` varchar(64) NOT NULL DEFAULT '' COMMENT '任务名称',
                            `job_group` varchar(64) NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
                            `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
                            `cron_expression` varchar(255) NULL DEFAULT '' COMMENT 'cron执行表达式',
                            `misfire_policy` varchar(20) NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
                            `concurrent` char(1) NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
                            `status` char(1) NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
                            `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                            `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                            `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                            `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                            `remark` varchar(500) NULL DEFAULT '' COMMENT '备注信息',
                            PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '0/1 * * * * ?', '1', '1', '1', 'admin', '2023-03-16 13:18:55', 'admin', '2023-03-17 18:26:24', '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'hhTask.ryParams(\'hh\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2023-03-16 13:18:55', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'hhTask.ryMultipleParams(\'hh\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2023-03-16 13:18:55', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
                                `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
                                `job_name` varchar(64) NOT NULL COMMENT '任务名称',
                                `job_group` varchar(64) NOT NULL COMMENT '任务组名',
                                `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
                                `job_message` varchar(500) NULL DEFAULT NULL COMMENT '日志信息',
                                `status` char(1) NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
                                `exception_info` varchar(2000) NULL DEFAULT '' COMMENT '异常信息',
                                `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
                                   `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
                                   `user_name` varchar(50) NULL DEFAULT '' COMMENT '用户账号',
                                   `ipaddr` varchar(128) NULL DEFAULT '' COMMENT '登录IP地址',
                                   `login_location` varchar(255) NULL DEFAULT '' COMMENT '登录地点',
                                   `browser` varchar(50) NULL DEFAULT '' COMMENT '浏览器类型',
                                   `os` varchar(50) NULL DEFAULT '' COMMENT '操作系统',
                                   `status` char(1) NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
                                   `msg` varchar(255) NULL DEFAULT '' COMMENT '提示消息',
                                   `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
                                   PRIMARY KEY (`info_id`) USING BTREE,
                                   INDEX `idx_sys_logininfor_s`(`status`) USING BTREE,
                                   INDEX `idx_sys_logininfor_lt`(`login_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 132 COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
                             `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
                             `menu_name` varchar(50) NOT NULL COMMENT '菜单名称',
                             `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
                             `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
                             `path` varchar(200) NULL DEFAULT '' COMMENT '路由地址',
                             `component` varchar(255) NULL DEFAULT NULL COMMENT '组件路径',
                             `query` varchar(255) NULL DEFAULT NULL COMMENT '路由参数',
                             `is_frame` int(1) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
                             `is_cache` int(1) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
                             `menu_type` char(1) NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
                             `visible` char(1) NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
                             `status` char(1) NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
                             `perms` varchar(100) NULL DEFAULT NULL COMMENT '权限标识',
                             `icon` varchar(100) NULL DEFAULT '#' COMMENT '菜单图标',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) NULL DEFAULT '' COMMENT '备注',
                             PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1125 COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2023-03-16 13:18:52', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2023-03-16 13:18:52', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2023-03-16 13:18:52', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2023-03-16 13:18:52', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2023-03-16 13:18:52', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2023-03-16 13:18:52', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2023-03-16 13:18:52', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2023-03-16 13:18:52', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2023-03-16 13:18:52', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2023-03-16 13:18:53', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2023-03-16 13:18:53', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2023-03-16 13:18:53', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2023-03-16 13:18:53', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2023-03-16 13:18:53', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2023-03-16 13:18:53', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2023-03-16 13:18:53', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2023-03-16 13:18:53', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2023-03-16 13:18:53', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2023-03-16 13:18:53', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2023-03-16 13:18:53', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2023-03-16 13:18:53', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2023-03-16 13:18:53', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2023-03-16 13:18:53', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2023-03-16 13:18:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1061, '测试菜单', 0, 40, 'test', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'example', 'admin', '2023-03-17 18:15:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1074, '测试树', 1061, 1, 'tree', 'test/tree/index', NULL, 1, 0, 'C', '0', '0', 'test:tree:list', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '测试树菜单');
INSERT INTO `sys_menu` VALUES (1075, '测试树查询', 1074, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:tree:query', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1076, '测试树新增', 1074, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:tree:add', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1077, '测试树修改', 1074, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:tree:edit', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1078, '测试树删除', 1074, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:tree:remove', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1079, '测试树导出', 1074, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:tree:export', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1080, '常规演示', 1061, 1, 'common', 'test/common/index', NULL, 1, 0, 'C', '0', '0', 'test:common:list', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '常规演示菜单');
INSERT INTO `sys_menu` VALUES (1081, '常规演示查询', 1080, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:common:query', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1082, '常规演示新增', 1080, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:common:add', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1083, '常规演示修改', 1080, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:common:edit', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1084, '常规演示删除', 1080, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:common:remove', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1085, '常规演示导出', 1080, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:common:export', '#', 'admin', '2023-03-25 00:21:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1092, 'OA 请假申请', 1061, 1, 'leave', 'test/leave/index', NULL, 1, 0, 'C', '0', '0', 'test:leave:list', '#', 'admin', '2023-04-02 18:14:21', '', NULL, 'OA 请假申请菜单');
INSERT INTO `sys_menu` VALUES (1093, 'OA 请假申请查询', 1092, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:query', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1094, 'OA 请假申请新增', 1092, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:add', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1095, 'OA 请假申请详情', 1092, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:detail', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1096, 'OA 请假申请修改', 1092, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:edit', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1097, 'OA 请假申请删除', 1092, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:remove', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1098, 'OA 请假申请导出', 1092, 6, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:leave:export', '#', 'admin', '2023-04-02 18:14:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1099, '主子演示', 1061, 1, 'mater', 'test/mater/index', NULL, 1, 0, 'C', '0', '0', 'test:mater:list', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '主子演示菜单');
INSERT INTO `sys_menu` VALUES (1100, '主子演示查询', 1099, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:query', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1101, '主子演示新增', 1099, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:add', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1102, '主子演示详情', 1099, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:detail', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1103, '主子演示修改', 1099, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:edit', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1104, '主子演示删除', 1099, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:remove', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1105, '主子演示导出', 1099, 6, '#', '', NULL, 1, 0, 'F', '0', '0', 'test:mater:export', '#', 'admin', '2023-04-07 12:59:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1106, '流程管理', 0, 4, 'flow', NULL, NULL, 1, 0, 'M', '0', '0', '', 'cascader', 'admin', '2023-04-11 11:02:28', 'admin', '2023-04-11 11:02:42', '');
INSERT INTO `sys_menu` VALUES (1107, '流程定义', 1106, 1, 'definition', 'flow/definition/index', NULL, 1, 0, 'C', '0', '0', 'flow:definition:list', 'online', 'admin', '2023-04-11 13:06:38', 'admin', '2023-04-13 13:00:05', '流程定义菜单');
INSERT INTO `sys_menu` VALUES (1108, '流程定义查询', 1107, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'flow:definition:query', '#', 'admin', '2023-04-11 13:06:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1109, '流程定义新增', 1107, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'flow:definition:add', '#', 'admin', '2023-04-11 13:06:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1110, '流程设计', 1107, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'flow:definition:design', '#', 'admin', '2023-04-11 13:06:38', 'admin', '2023-04-14 12:01:20', '');
INSERT INTO `sys_menu` VALUES (1111, '流程定义修改', 1107, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'flow:definition:edit', '#', 'admin', '2023-04-11 13:06:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1112, '流程定义删除', 1107, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'flow:definition:remove', '#', 'admin', '2023-04-11 13:06:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1113, '保存流程结点', 1107, 6, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:saveNode', '#', 'admin', '2023-04-13 01:09:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1114, '跳转规则配置', 1107, 7, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:skip', '#', 'admin', '2023-04-13 01:11:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1115, '查看流程设计', 1107, 8, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:queryDesign', '#', 'admin', '2023-04-14 12:02:37', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1116, '发布', 1107, 9, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:publish', '#', 'admin', '2023-04-14 17:03:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1117, '取消发布', 1107, 10, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:unPublish', '#', 'admin', '2023-04-14 23:05:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1118, '待办任务', 1106, 2, 'todo', 'flow/task/todo/index', NULL, 1, 0, 'C', '0', '0', 'flow:execute:toDoPage', 'guide', 'admin', '2023-04-17 17:21:21', 'admin', '2023-06-11 00:33:39', '');
INSERT INTO `sys_menu` VALUES (1119, '办理', 1118, 2, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:execute:handle', '#', 'admin', '2023-04-22 16:03:38', 'admin', '2023-06-02 08:59:46', '');
INSERT INTO `sys_menu` VALUES (1120, '提交审批', 1092, 7, '', NULL, NULL, 1, 0, 'F', '0', '0', 'test:leave:submit', '#', 'admin', '2023-04-24 12:34:40', 'admin', '2023-05-07 02:39:33', '');
INSERT INTO `sys_menu` VALUES (1122, '已办任务', 1106, 3, '1', 'flow/task/done/index', NULL, 1, 0, 'C', '0', '0', 'flow:execute:donePage', 'druid', 'admin', '2023-05-06 13:01:37', 'admin', '2023-06-02 08:59:50', '');
INSERT INTO `sys_menu` VALUES (1123, '已办任务历史记录', 1122, 1, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:execute:doneList', '#', 'admin', '2023-06-02 13:12:11', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1124, '导入流程定义', 1107, 11, '', NULL, NULL, 1, 0, 'F', '0', '0', 'flow:definition:importDefinition', '#', 'admin', '2023-06-04 23:52:33', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
                               `notice_id` int(4) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
                               `notice_title` varchar(50) NOT NULL COMMENT '公告标题',
                               `notice_type` char(1) NOT NULL COMMENT '公告类型（1通知 2公告）',
                               `notice_content` longblob NULL COMMENT '公告内容',
                               `status` char(1) NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
                               `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                               `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                               `remark` varchar(255) NULL DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2023-03-16 13:18:55', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2023-03-16 13:18:55', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (3, '啊实打实', '1', 0x3C703EE998BFE696AFE9A1BF20203C2F703E, '0', 'admin', '2023-05-05 08:51:43', '', NULL, NULL);
INSERT INTO `sys_notice` VALUES (4, '<ewr', '1', NULL, '0', 'admin', '2023-08-28 16:25:53', 'admin', '2023-08-28 16:26:31', NULL);

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
                                 `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
                                 `title` varchar(50) NULL DEFAULT '' COMMENT '模块标题',
                                 `business_type` int(2) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
                                 `method` varchar(100) NULL DEFAULT '' COMMENT '方法名称',
                                 `request_method` varchar(10) NULL DEFAULT '' COMMENT '请求方式',
                                 `operator_type` int(1) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
                                 `oper_name` varchar(50) NULL DEFAULT '' COMMENT '操作人员',
                                 `dept_name` varchar(50) NULL DEFAULT '' COMMENT '部门名称',
                                 `oper_url` varchar(255) NULL DEFAULT '' COMMENT '请求URL',
                                 `oper_ip` varchar(128) NULL DEFAULT '' COMMENT '主机地址',
                                 `oper_location` varchar(255) NULL DEFAULT '' COMMENT '操作地点',
                                 `oper_param` varchar(2000) NULL DEFAULT '' COMMENT '请求参数',
                                 `json_result` varchar(2000) NULL DEFAULT '' COMMENT '返回参数',
                                 `status` int(1) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
                                 `error_msg` varchar(2000) NULL DEFAULT '' COMMENT '错误消息',
                                 `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
                                 `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
                                 PRIMARY KEY (`oper_id`) USING BTREE,
                                 INDEX `idx_sys_oper_log_bt`(`business_type`) USING BTREE,
                                 INDEX `idx_sys_oper_log_s`(`status`) USING BTREE,
                                 INDEX `idx_sys_oper_log_ot`(`oper_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1142 COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;


-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
                             `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
                             `post_code` varchar(64) NOT NULL COMMENT '岗位编码',
                             `post_name` varchar(50) NOT NULL COMMENT '岗位名称',
                             `post_sort` int(4) NOT NULL COMMENT '显示顺序',
                             `status` char(1) NOT NULL COMMENT '状态（0正常 1停用）',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2023-03-16 13:18:52', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2023-03-16 13:18:52', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2023-03-16 13:18:52', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2023-03-16 13:18:52', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
                             `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
                             `role_name` varchar(30) NOT NULL COMMENT '角色名称',
                             `role_key` varchar(100) NOT NULL COMMENT '角色权限字符串',
                             `role_sort` int(4) NOT NULL COMMENT '显示顺序',
                             `data_scope` char(1) NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
                             `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
                             `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
                             `status` char(1) NOT NULL COMMENT '角色状态（0正常 1停用）',
                             `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2023-03-16 13:18:52', 'admin', '2023-04-02 18:14:45', '普通角色');
INSERT INTO `sys_role` VALUES (3, '领导', 'leader', 3, '1', 1, 1, '0', '0', 'admin', '2023-05-27 16:43:20', 'admin', '2023-06-02 13:12:30', NULL);
INSERT INTO `sys_role` VALUES (4, '员工', 'staff', 0, '1', 1, 1, '0', '0', 'admin', '2023-05-27 16:44:05', 'admin', '2023-09-03 16:11:17', NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
                                  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
                                  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
                                  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
                                  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
                                  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
                                  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);
INSERT INTO `sys_role_menu` VALUES (2, 1061);
INSERT INTO `sys_role_menu` VALUES (2, 1074);
INSERT INTO `sys_role_menu` VALUES (2, 1075);
INSERT INTO `sys_role_menu` VALUES (2, 1076);
INSERT INTO `sys_role_menu` VALUES (2, 1077);
INSERT INTO `sys_role_menu` VALUES (2, 1078);
INSERT INTO `sys_role_menu` VALUES (2, 1079);
INSERT INTO `sys_role_menu` VALUES (2, 1080);
INSERT INTO `sys_role_menu` VALUES (2, 1081);
INSERT INTO `sys_role_menu` VALUES (2, 1082);
INSERT INTO `sys_role_menu` VALUES (2, 1083);
INSERT INTO `sys_role_menu` VALUES (2, 1084);
INSERT INTO `sys_role_menu` VALUES (2, 1085);
INSERT INTO `sys_role_menu` VALUES (2, 1092);
INSERT INTO `sys_role_menu` VALUES (2, 1093);
INSERT INTO `sys_role_menu` VALUES (2, 1094);
INSERT INTO `sys_role_menu` VALUES (2, 1095);
INSERT INTO `sys_role_menu` VALUES (2, 1096);
INSERT INTO `sys_role_menu` VALUES (2, 1097);
INSERT INTO `sys_role_menu` VALUES (2, 1098);
INSERT INTO `sys_role_menu` VALUES (3, 1061);
INSERT INTO `sys_role_menu` VALUES (3, 1092);
INSERT INTO `sys_role_menu` VALUES (3, 1093);
INSERT INTO `sys_role_menu` VALUES (3, 1094);
INSERT INTO `sys_role_menu` VALUES (3, 1095);
INSERT INTO `sys_role_menu` VALUES (3, 1096);
INSERT INTO `sys_role_menu` VALUES (3, 1097);
INSERT INTO `sys_role_menu` VALUES (3, 1098);
INSERT INTO `sys_role_menu` VALUES (3, 1106);
INSERT INTO `sys_role_menu` VALUES (3, 1107);
INSERT INTO `sys_role_menu` VALUES (3, 1108);
INSERT INTO `sys_role_menu` VALUES (3, 1109);
INSERT INTO `sys_role_menu` VALUES (3, 1110);
INSERT INTO `sys_role_menu` VALUES (3, 1111);
INSERT INTO `sys_role_menu` VALUES (3, 1112);
INSERT INTO `sys_role_menu` VALUES (3, 1113);
INSERT INTO `sys_role_menu` VALUES (3, 1114);
INSERT INTO `sys_role_menu` VALUES (3, 1115);
INSERT INTO `sys_role_menu` VALUES (3, 1116);
INSERT INTO `sys_role_menu` VALUES (3, 1117);
INSERT INTO `sys_role_menu` VALUES (3, 1118);
INSERT INTO `sys_role_menu` VALUES (3, 1119);
INSERT INTO `sys_role_menu` VALUES (3, 1120);
INSERT INTO `sys_role_menu` VALUES (3, 1122);
INSERT INTO `sys_role_menu` VALUES (3, 1123);
INSERT INTO `sys_role_menu` VALUES (4, 1061);
INSERT INTO `sys_role_menu` VALUES (4, 1092);
INSERT INTO `sys_role_menu` VALUES (4, 1093);
INSERT INTO `sys_role_menu` VALUES (4, 1094);
INSERT INTO `sys_role_menu` VALUES (4, 1095);
INSERT INTO `sys_role_menu` VALUES (4, 1096);
INSERT INTO `sys_role_menu` VALUES (4, 1097);
INSERT INTO `sys_role_menu` VALUES (4, 1098);
INSERT INTO `sys_role_menu` VALUES (4, 1106);
INSERT INTO `sys_role_menu` VALUES (4, 1107);
INSERT INTO `sys_role_menu` VALUES (4, 1108);
INSERT INTO `sys_role_menu` VALUES (4, 1109);
INSERT INTO `sys_role_menu` VALUES (4, 1110);
INSERT INTO `sys_role_menu` VALUES (4, 1111);
INSERT INTO `sys_role_menu` VALUES (4, 1112);
INSERT INTO `sys_role_menu` VALUES (4, 1113);
INSERT INTO `sys_role_menu` VALUES (4, 1114);
INSERT INTO `sys_role_menu` VALUES (4, 1115);
INSERT INTO `sys_role_menu` VALUES (4, 1116);
INSERT INTO `sys_role_menu` VALUES (4, 1117);
INSERT INTO `sys_role_menu` VALUES (4, 1118);
INSERT INTO `sys_role_menu` VALUES (4, 1119);
INSERT INTO `sys_role_menu` VALUES (4, 1120);
INSERT INTO `sys_role_menu` VALUES (4, 1122);
INSERT INTO `sys_role_menu` VALUES (4, 1123);
INSERT INTO `sys_role_menu` VALUES (4, 1124);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
                             `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
                             `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
                             `user_name` varchar(30) NOT NULL COMMENT '用户账号',
                             `nick_name` varchar(30) NOT NULL COMMENT '用户昵称',
                             `user_type` varchar(2) NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
                             `email` varchar(50) NULL DEFAULT '' COMMENT '用户邮箱',
                             `phonenumber` varchar(11) NULL DEFAULT '' COMMENT '手机号码',
                             `sex` char(1) NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
                             `avatar` varchar(100) NULL DEFAULT '' COMMENT '头像地址',
                             `password` varchar(100) NULL DEFAULT '' COMMENT '密码',
                             `status` char(1) NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
                             `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `login_ip` varchar(128) NULL DEFAULT '' COMMENT '最后登录IP',
                             `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '超级管理员', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2023-10-19 15:01:16', 'admin', '2023-03-16 13:18:52', '', '2023-10-19 15:01:16', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'staff', '普通角色', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2023-09-03 22:25:37', 'admin', '2023-03-16 13:18:52', 'admin', '2023-09-03 22:27:16', '测试员');
INSERT INTO `sys_user` VALUES (3, 100, 'sss', 'sss', '00', '', '', '0', '', '$2a$10$CxVZh5odoL9EoknGczQapeD10dS9UBh/vpOOuZXRT9HVZ/1utwyDG', '0', '2', '', NULL, 'admin', '2023-03-23 15:19:22', '', NULL, '1312');
INSERT INTO `sys_user` VALUES (4, 105, 'leaveStaff', '请假员工', '00', '', '', '0', '', '$2a$10$8tbCSBjTljk5vUbKvfibE.OSWufn72coFuZb74b.qQTeqDWMcO/KK', '0', '0', '127.0.0.1', '2023-09-03 23:54:05', 'admin', '2023-05-27 16:45:07', 'admin', '2023-09-03 23:54:30', NULL);
INSERT INTO `sys_user` VALUES (5, 103, 'leader', '领导', '00', '', '', '0', '', '$2a$10$UEwQowgXD7amXAFiRklex.zqihZOaUdQpf.uO0BWPSoR1MuZI8/Zq', '0', '0', '127.0.0.1', '2023-09-03 23:54:16', 'admin', '2023-05-27 16:45:22', 'admin', '2023-09-03 23:54:16', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
                                  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
                                  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
                                  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
                                  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
                                  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
                                  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (1, 2);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (4, 4);
INSERT INTO `sys_user_role` VALUES (5, 3);

-- ----------------------------
-- Table structure for test_common
-- ----------------------------
DROP TABLE IF EXISTS `test_common`;
CREATE TABLE `test_common`  (
                                `id` bigint(20) NOT NULL COMMENT '主键id',
                                `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                                `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                                `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                                `title` varchar(64) NULL DEFAULT NULL COMMENT '标题',
                                `level` bigint(20) NULL DEFAULT NULL COMMENT '级别（取数据字典）',
                                `send_doc_no` varchar(64) NULL DEFAULT NULL COMMENT '发文字号',
                                `send_doc_unit` varchar(64) NULL DEFAULT NULL COMMENT '发文单位',
                                `publish_time` date NULL DEFAULT NULL COMMENT '发布时间',
                                `deadline` datetime NULL DEFAULT NULL COMMENT '截至日期',
                                `label` longtext NULL COMMENT '标签',
                                `content` longtext NULL COMMENT '文章内容',
                                `money` decimal(18, 2) NULL DEFAULT NULL COMMENT '金额',
                                `views` bigint(20) NULL DEFAULT NULL COMMENT '阅读次数',
                                `newfileId` varchar(200) NULL DEFAULT NULL COMMENT '附件',
                                `imageId` varchar(200) NULL DEFAULT NULL COMMENT '图片',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '常规表演示' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test_common
-- ----------------------------
INSERT INTO `test_common` VALUES (132, '32', NULL, '', NULL, '0', '1232', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for test_leave
-- ----------------------------
DROP TABLE IF EXISTS `test_leave`;
CREATE TABLE `test_leave`  (
                               `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键',
                               `type` tinyint(4) NOT NULL COMMENT '请假类型',
                               `reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请假原因',
                               `start_time` datetime NOT NULL COMMENT '开始时间',
                               `end_time` datetime NOT NULL COMMENT '结束时间',
                               `day` tinyint(4) NOT NULL COMMENT '请假天数',
                               `instance_id` bigint(20) NULL DEFAULT NULL COMMENT '流程实例的id',
                               `node_code` varchar(100) NULL DEFAULT NULL COMMENT '节点编码',
                               `node_name` varchar(100) NULL DEFAULT NULL COMMENT '流程节点名称',
                               `flow_status` tinyint(1) NULL DEFAULT NULL COMMENT '流程状态（0待提交 1审批中 2 审批通过 8已完成 9已驳回 10失效）',
                               `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'OA 请假申请表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test_leave
-- ----------------------------
INSERT INTO `test_leave` VALUES (1714900822741094400, 0, '1', '2023-10-19 15:06:28', '2023-10-19 15:06:30', 1, 1164580349263613952, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 8, 'admin', '2023-10-19 15:06:32', 'admin', '2023-10-19 15:11:56', '0');
INSERT INTO `test_leave` VALUES (1714902279766806528, 0, '312', '2023-10-19 15:12:16', '2023-10-19 15:12:17', 1, 1164581806301908992, '9edc9b26-cab4-4fd4-9a30-c89f11626911', 'hr审批', 8, 'admin', '2023-10-19 15:12:20', 'admin', '2023-10-19 15:12:38', '0');
INSERT INTO `test_leave` VALUES (1714902406527062016, 0, '312', '2023-10-19 15:12:47', '2023-10-19 15:12:48', 1, 1164581933066358784, '2', '待提交', 9, 'admin', '2023-10-19 15:12:50', 'admin', '2023-10-19 15:13:04', '0');
INSERT INTO `test_leave` VALUES (1714907510969864192, 1, 'ewqe', '2023-10-19 15:33:04', '2023-10-19 15:33:05', 1, 1164587037500772352, '4', '大组长审批', 8, 'admin', '2023-10-19 15:33:07', 'admin', '2023-10-19 15:33:36', '0');
INSERT INTO `test_leave` VALUES (1714907737898487808, 1, 'ewq', '2023-10-19 15:33:58', '2023-10-19 15:33:59', 1, 1164587264437784576, '4', '大组长审批', 9, 'admin', '2023-10-19 15:34:01', 'admin', '2023-10-19 15:37:53', '0');
INSERT INTO `test_leave` VALUES (1714913994382381056, 2, '13', '2023-10-19 15:58:49', '2023-10-19 15:58:51', 1, 1164593520909094912, '43563e5c-42fb-4f46-936d-70f8727943bf', '董事长审批', 8, 'admin', '2023-10-19 15:58:52', 'admin', '2023-10-19 16:09:01', '0');
INSERT INTO `test_leave` VALUES (1714917487008681984, 2, '321', '2023-10-19 16:12:42', '2023-10-19 16:12:44', 1, 1164597013522812928, '5', '大组长审批', 1, 'admin', '2023-10-19 16:12:45', 'admin', '2023-10-19 16:12:57', '0');
INSERT INTO `test_leave` VALUES (1714919890160324608, 3, '312', '2023-10-19 16:19:50', '2023-10-19 16:19:51', 1, 1164599416678649856, '6', '部门经理审批', 8, 'admin', '2023-10-19 16:22:18', 'admin', '2023-10-19 16:22:48', '0');
INSERT INTO `test_leave` VALUES (1714920110856212480, 3, '312', '2023-10-19 16:23:08', '2023-10-19 16:23:10', 1, 1164599637374537728, '5', '大组长审批', 1, 'admin', '2023-10-19 16:23:11', 'admin', '2023-10-19 16:23:25', '0');

-- ----------------------------
-- Table structure for test_mater
-- ----------------------------
DROP TABLE IF EXISTS `test_mater`;
CREATE TABLE `test_mater`  (
                               `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '事务所id',
                               `law_firm_name` varchar(30) NULL DEFAULT '' COMMENT '律师所名称',
                               `address` varchar(255) NULL DEFAULT NULL COMMENT '地址',
                               `file_id` varchar(255) NULL DEFAULT NULL COMMENT 'logo图片id',
                               `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                               `state` tinyint(2) NULL DEFAULT NULL COMMENT '状态',
                               `publish_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
                               `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间/提交时间',
                               `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1705084282189516801 COMMENT = '主子表演示' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test_mater
-- ----------------------------
INSERT INTO `test_mater` VALUES (1705084182427996160, 'wq', 'qq', NULL, '2', NULL, NULL, 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_mater` VALUES (1705084182432190464, 'wq', 'qq', NULL, '2', NULL, NULL, 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_mater` VALUES (1705084282189516800, 'w', 'qw', '/profile/upload/2023/10/07/测试_20231007172042A001.jpg', '0', NULL, NULL, 'admin', '2023-09-22 12:59:06', 'admin', '2023-10-07 17:20:43');

-- ----------------------------
-- Table structure for test_sub
-- ----------------------------
DROP TABLE IF EXISTS `test_sub`;
CREATE TABLE `test_sub`  (
                             `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '律师id',
                             `legal_id` bigint(20) NOT NULL COMMENT '事务所id',
                             `lawyer_name` varchar(30) NULL DEFAULT NULL COMMENT '律师名称',
                             `phone` bigint(20) NULL DEFAULT NULL COMMENT '联系电话',
                             `brief_introduction` varchar(255) NULL DEFAULT NULL COMMENT '简介',
                             `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `create_by` varchar(64) NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间/提交时间',
                             `update_by` varchar(64) NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1710585937165160449 COMMENT = '子表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test_sub
-- ----------------------------
INSERT INTO `test_sub` VALUES (1705084182503493632, 1705084182432190464, 'eqw', 17688968436, '', '2', 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_sub` VALUES (1705084182503493633, 1705084182427996160, 'eqw', 17688968436, '', '2', 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_sub` VALUES (1705084182511882240, 1705084182427996160, 'qwe', 17688968436, '', '2', 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_sub` VALUES (1705084182511882241, 1705084182432190464, 'qwe', 17688968436, '', '2', 'admin', '2023-09-22 12:58:43', 'admin', '2023-09-22 12:58:43');
INSERT INTO `test_sub` VALUES (1705084282202099712, 1705084282189516800, 'w', 176889, '', '2', 'admin', '2023-09-22 12:59:06', 'admin', '2023-09-22 12:59:06');
INSERT INTO `test_sub` VALUES (1705084282210488320, 1705084282189516800, '12', 176889684, '', '2', 'admin', '2023-09-22 12:59:06', 'admin', '2023-09-22 12:59:06');
INSERT INTO `test_sub` VALUES (1710585937148383232, 1705084282189516800, 'w', 176889, '', '0', 'admin', '2023-09-22 12:59:06', 'admin', '2023-09-22 12:59:06');
INSERT INTO `test_sub` VALUES (1710585937165160448, 1705084282189516800, '12', 176889684, '', '0', 'admin', '2023-09-22 12:59:06', 'admin', '2023-09-22 12:59:06');

-- ----------------------------
-- Table structure for test_tree
-- ----------------------------
DROP TABLE IF EXISTS `test_tree`;
CREATE TABLE `test_tree`  (
                              `id` bigint(20) NOT NULL COMMENT '主键',
                              `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父id',
                              `tree_name` varchar(255) NULL DEFAULT NULL COMMENT '值',
                              `version` int(11) NULL DEFAULT 0 COMMENT '版本',
                              `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                              `create_by` varchar(64) NULL DEFAULT NULL COMMENT '创建人',
                              `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                              `update_by` varchar(64) NULL DEFAULT NULL COMMENT '更新人',
                              `del_flag` char(1) NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB COMMENT = '测试树表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of test_tree
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
