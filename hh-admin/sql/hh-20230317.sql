/*
 Navicat Premium Data Transfer

 Source Server         : 本机-mysql
 Source Server Type    : MySQL
 Source Server Version : 50737
 Source Host           : 127.0.0.1:3306
 Source Schema         : hh-vue

 Target Server Type    : MySQL
 Target Server Version : 50737
 File Encoding         : 65001

 Date: 26/03/2023 00:13:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for flow_flowable
-- ----------------------------
DROP TABLE IF EXISTS `flow_flowable`;
CREATE TABLE `flow_flowable`  (
                                  `id` bigint(20) NOT NULL COMMENT '主键id',
                                  `business_id` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '业务id',
                                  `flow_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程状态编码',
                                  `flow_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程名称编码',
                                  `flow_version` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程版本',
                                  `user_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程创建者编码',
                                  `user_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程创建者',
                                  `info_id` bigint(20) NOT NULL COMMENT '对应flow_info表的id',
                                  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
                                  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                  `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '动态流程表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flow_flowable
-- ----------------------------

-- ----------------------------
-- Table structure for flow_info
-- ----------------------------
DROP TABLE IF EXISTS `flow_info`;
CREATE TABLE `flow_info`  (
                              `id` bigint(20) UNSIGNED NOT NULL COMMENT '流程ID',
                              `flow_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程编码',
                              `flow_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程名称',
                              `version` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程版本',
                              `is_delete` tinyint(1) NOT NULL COMMENT '是否删除(0未删除,1已删除)',
                              `is_publish` tinyint(1) NOT NULL COMMENT '是否开启流程(0未开启,1开启)',
                              `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
                              `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                              `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
                              `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                              `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                              PRIMARY KEY (`id`) USING BTREE,
                              UNIQUE INDEX `flow_code_version`(`flow_code`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '流程表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flow_info
-- ----------------------------

-- ----------------------------
-- Table structure for flow_line
-- ----------------------------
DROP TABLE IF EXISTS `flow_line`;
CREATE TABLE `flow_line`  (
                              `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键id',
                              `info_id` bigint(20) NOT NULL,
                              `point_id` bigint(20) NOT NULL COMMENT '结点id',
                              `now_point_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                              `user_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色编码(该节点能被哪些角色审核)',
                              `user_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色名称',
                              `next_point_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                              `condition_value` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                              `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
                              `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                              `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
                              `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                              `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '结点跳转关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flow_line
-- ----------------------------

-- ----------------------------
-- Table structure for flow_point
-- ----------------------------
DROP TABLE IF EXISTS `flow_point`;
CREATE TABLE `flow_point`  (
                               `ID` bigint(20) UNSIGNED NOT NULL COMMENT '流程主键id',
                               `point_type` tinyint(1) NOT NULL COMMENT '结点类型,0开始结点,1中间节点,2结束结点',
                               `info_id` bigint(20) NOT NULL COMMENT '流程id',
                               `point_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程结点名称',
                               `point_code` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '流程结点编码',
                               `version` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '版本',
                               `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                               `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                               `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                               PRIMARY KEY (`ID`) USING BTREE,
                               UNIQUE INDEX `info_id_code`(`info_id`, `point_code`) USING BTREE COMMENT '保证一个流程中point_code是唯一的'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '流程节点表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flow_point
-- ----------------------------

-- ----------------------------
-- Table structure for flow_record
-- ----------------------------
DROP TABLE IF EXISTS `flow_record`;
CREATE TABLE `flow_record`  (
                                `id` bigint(40) UNSIGNED NOT NULL COMMENT '流程记录Id',
                                `flow_status` tinyint(4) NULL DEFAULT NULL COMMENT '执行状态(0未执行,1已执行)',
                                `flow_from` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '开始结点编码',
                                `flow_to` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '目标结点编码',
                                `flow_from_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '开始流程名称',
                                `flow_to_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '结束流程名称',
                                `user_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号角色编码(只记录该流程审核时用的角色)',
                                `user_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号名称',
                                `flowable_id` bigint(20) NOT NULL COMMENT '动态流程表',
                                `message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '流程中间信息',
                                `condition_value` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '跳转条件',
                                `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                                `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                                `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程记录表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of flow_record
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
                              `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
                              `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
                              `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
                              `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
                              `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
                              `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
                              `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
                              `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
                              `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
                              `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
                              `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
                              `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
                              `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
                              `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
                              `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
                              `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                              `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                              `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                              `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                              `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                              PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'test_common', '常规表演示', NULL, NULL, 'TestCommon', 'crud', 'com.hh.test', 'test', 'common', '常规演示', 'hh', '0', '/', '{\"parentMenuId\":\"1061\"}', 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:54', NULL);
INSERT INTO `gen_table` VALUES (2, 'test_tree', '测试树表', '', '', 'TestTree', 'tree', 'com.hh.test', 'test', 'tree', '测试树', 'hh', '0', '/', '{\"treeCode\":\"id\",\"treeName\":\"tree_name\",\"treeParentCode\":\"parent_id\",\"parentMenuId\":\"1061\"}', 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
                                     `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
                                     `table_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '归属表编号',
                                     `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
                                     `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
                                     `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
                                     `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
                                     `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
                                     `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
                                     `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
                                     `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
                                     `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
                                     `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
                                     `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
                                     `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
                                     `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
                                     `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
                                     `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
                                     `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
                                     `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                                     `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                     `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                                     `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                     PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, '1', 'id', '主键id', 'bigint(20)', 'Long', 'id', '1', '1', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (2, '1', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (3, '1', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 3, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (4, '1', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 4, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (5, '1', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (6, '1', 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (7, '1', 'title', '标题', 'varchar(64)', 'String', 'title', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (8, '1', 'level', '级别', 'bigint(20)', 'Long', 'level', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (9, '1', 'send_doc_no', '发文字号', 'varchar(64)', 'String', 'sendDocNo', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (10, '1', 'send_doc_unit', '发文单位', 'varchar(64)', 'String', 'sendDocUnit', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (11, '1', 'publish_time', '发布时间', 'date', 'Date', 'publishTime', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (12, '1', 'deadline', '截至日期', 'datetime', 'Date', 'deadline', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (13, '1', 'label', '标签', 'longtext', 'String', 'label', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'textarea', '', 13, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (14, '1', 'content', '文章内容', 'longtext', 'String', 'content', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'editor', '', 14, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (15, '1', 'money', '金额', 'decimal(18,2)', 'BigDecimal', 'money', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (16, '1', 'views', '阅读次数', 'bigint(20)', 'Long', 'views', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (17, '1', 'newfileId', '附件', 'varchar(100)', 'String', 'newfileId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'fileUpload', '', 17, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (18, '1', 'imageId', '图片', 'varchar(100)', 'String', 'imageId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'imageUpload', '', 18, 'admin', '2023-03-17 18:14:09', '', '2023-03-25 00:18:55');
INSERT INTO `gen_table_column` VALUES (19, '2', 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (20, '2', 'parent_id', '父id', 'int(11)', 'Long', 'parentId', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (21, '2', 'tree_name', '值', 'varchar(255)', 'String', 'treeName', '0', '0', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (22, '2', 'version', '版本', 'int(11)', 'Long', 'version', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (23, '2', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (24, '2', 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (25, '2', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (26, '2', 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', NULL, '0', '0', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');
INSERT INTO `gen_table_column` VALUES (27, '2', 'del_flag', '删除标志', 'int(11)', 'Long', 'delFlag', '0', '0', NULL, '0', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2023-03-23 23:26:34', '', '2023-03-25 00:19:21');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
                                       `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                       `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                       `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                       `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
                                       PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                       CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
                                   `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                   `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
                                   `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
                                   PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
                                       `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                       `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                       `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                       `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
                                       `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
                                       PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                       CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
                                        `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                        `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
                                        `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                        `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                        `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
                                        `fired_time` bigint(13) NOT NULL COMMENT '触发的时间',
                                        `sched_time` bigint(13) NOT NULL COMMENT '定时器制定的时间',
                                        `priority` int(11) NOT NULL COMMENT '优先级',
                                        `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
                                        `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
                                        `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
                                        `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
                                        `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
                                        PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
                                     `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                     `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
                                     `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
                                     `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
                                     `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
                                     `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
                                     `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
                                     `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
                                     `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
                                     `job_data` blob NULL COMMENT '存放持久化job对象',
                                     PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
                               `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                               `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
                               PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
                                             `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                             `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                             PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
                                         `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                         `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
                                         `last_checkin_time` bigint(13) NOT NULL COMMENT '上次检查时间',
                                         `checkin_interval` bigint(13) NOT NULL COMMENT '检查间隔时间',
                                         PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
                                         `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                         `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                         `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                         `repeat_count` bigint(7) NOT NULL COMMENT '重复的次数统计',
                                         `repeat_interval` bigint(12) NOT NULL COMMENT '重复的间隔时间',
                                         `times_triggered` bigint(10) NOT NULL COMMENT '已经触发的次数',
                                         PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                         CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
                                          `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                          `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
                                          `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
                                          `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
                                          `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
                                          `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
                                          `int_prop_1` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
                                          `int_prop_2` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
                                          `long_prop_1` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
                                          `long_prop_2` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
                                          `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
                                          `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
                                          `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
                                          `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
                                          PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                          CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
                                  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
                                  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
                                  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
                                  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
                                  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
                                  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
                                  `next_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
                                  `prev_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
                                  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
                                  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
                                  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
                                  `start_time` bigint(13) NOT NULL COMMENT '开始时间',
                                  `end_time` bigint(13) NULL DEFAULT NULL COMMENT '结束时间',
                                  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
                                  `misfire_instr` smallint(2) NULL DEFAULT NULL COMMENT '补偿执行的策略',
                                  `job_data` blob NULL COMMENT '存放持久化job对象',
                                  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
                                  INDEX `sched_name`(`sched_name`, `job_name`, `job_group`) USING BTREE,
                                  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
                               `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
                               `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
                               `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
                               `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
                               `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
                               `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                               `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                               `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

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
                             `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
                             `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
                             `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
                             `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
                             `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
                             `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
                             `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
                             `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                             PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', 'A科技', 0, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '董事长', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL);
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
                                  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
                                  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
                                  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
                                  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
                                  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
                                  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
                                  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
                                  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                                  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                                  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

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

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
                                  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
                                  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
                                  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
                                  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
                                  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                                  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                                  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                                  PRIMARY KEY (`dict_id`) USING BTREE,
                                  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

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

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
                            `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
                            `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
                            `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
                            `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
                            `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
                            `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
                            `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
                            `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
                            `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                            `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                            `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                            `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                            `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
                            PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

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
                                `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
                                `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
                                `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
                                `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
                                `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
                                `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
                                `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 978 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------
INSERT INTO `sys_job_log` VALUES (1, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (2, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (3, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (4, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (5, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (6, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (7, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (8, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (9, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (10, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:20');
INSERT INTO `sys_job_log` VALUES (11, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:21');
INSERT INTO `sys_job_log` VALUES (12, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:22');
INSERT INTO `sys_job_log` VALUES (13, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:23');
INSERT INTO `sys_job_log` VALUES (14, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:24');
INSERT INTO `sys_job_log` VALUES (15, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:25');
INSERT INTO `sys_job_log` VALUES (16, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:26');
INSERT INTO `sys_job_log` VALUES (17, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:27');
INSERT INTO `sys_job_log` VALUES (18, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:28');
INSERT INTO `sys_job_log` VALUES (19, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:29');
INSERT INTO `sys_job_log` VALUES (20, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:30');
INSERT INTO `sys_job_log` VALUES (21, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:31');
INSERT INTO `sys_job_log` VALUES (22, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:32');
INSERT INTO `sys_job_log` VALUES (23, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:33');
INSERT INTO `sys_job_log` VALUES (24, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:34');
INSERT INTO `sys_job_log` VALUES (25, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:35');
INSERT INTO `sys_job_log` VALUES (26, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:36');
INSERT INTO `sys_job_log` VALUES (27, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:37');
INSERT INTO `sys_job_log` VALUES (28, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:38');
INSERT INTO `sys_job_log` VALUES (29, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:39');
INSERT INTO `sys_job_log` VALUES (30, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:40');
INSERT INTO `sys_job_log` VALUES (31, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:41');
INSERT INTO `sys_job_log` VALUES (32, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:42');
INSERT INTO `sys_job_log` VALUES (33, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:43');
INSERT INTO `sys_job_log` VALUES (34, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:44');
INSERT INTO `sys_job_log` VALUES (35, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:45');
INSERT INTO `sys_job_log` VALUES (36, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:46');
INSERT INTO `sys_job_log` VALUES (37, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:47');
INSERT INTO `sys_job_log` VALUES (38, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:48');
INSERT INTO `sys_job_log` VALUES (39, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:49');
INSERT INTO `sys_job_log` VALUES (40, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:50');
INSERT INTO `sys_job_log` VALUES (41, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:51');
INSERT INTO `sys_job_log` VALUES (42, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:52');
INSERT INTO `sys_job_log` VALUES (43, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 07:31:53');
INSERT INTO `sys_job_log` VALUES (44, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:54');
INSERT INTO `sys_job_log` VALUES (45, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:55');
INSERT INTO `sys_job_log` VALUES (46, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:56');
INSERT INTO `sys_job_log` VALUES (47, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:31:57');
INSERT INTO `sys_job_log` VALUES (48, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:31:58');
INSERT INTO `sys_job_log` VALUES (49, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2070毫秒', '0', '', '2023-03-17 07:32:01');
INSERT INTO `sys_job_log` VALUES (50, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2382毫秒', '0', '', '2023-03-17 07:32:03');
INSERT INTO `sys_job_log` VALUES (51, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：459毫秒', '0', '', '2023-03-17 07:32:03');
INSERT INTO `sys_job_log` VALUES (52, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2060毫秒', '0', '', '2023-03-17 07:32:06');
INSERT INTO `sys_job_log` VALUES (53, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:06');
INSERT INTO `sys_job_log` VALUES (54, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:06');
INSERT INTO `sys_job_log` VALUES (55, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:06');
INSERT INTO `sys_job_log` VALUES (56, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:06');
INSERT INTO `sys_job_log` VALUES (57, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:07');
INSERT INTO `sys_job_log` VALUES (58, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:08');
INSERT INTO `sys_job_log` VALUES (59, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:09');
INSERT INTO `sys_job_log` VALUES (60, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:10');
INSERT INTO `sys_job_log` VALUES (61, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:11');
INSERT INTO `sys_job_log` VALUES (62, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:12');
INSERT INTO `sys_job_log` VALUES (63, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:13');
INSERT INTO `sys_job_log` VALUES (64, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:14');
INSERT INTO `sys_job_log` VALUES (65, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:15');
INSERT INTO `sys_job_log` VALUES (66, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:16');
INSERT INTO `sys_job_log` VALUES (67, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:17');
INSERT INTO `sys_job_log` VALUES (68, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:18');
INSERT INTO `sys_job_log` VALUES (69, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:19');
INSERT INTO `sys_job_log` VALUES (70, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:20');
INSERT INTO `sys_job_log` VALUES (71, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:21');
INSERT INTO `sys_job_log` VALUES (72, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:22');
INSERT INTO `sys_job_log` VALUES (73, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:23');
INSERT INTO `sys_job_log` VALUES (74, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:24');
INSERT INTO `sys_job_log` VALUES (75, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:25');
INSERT INTO `sys_job_log` VALUES (76, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:26');
INSERT INTO `sys_job_log` VALUES (77, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:27');
INSERT INTO `sys_job_log` VALUES (78, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:28');
INSERT INTO `sys_job_log` VALUES (79, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:29');
INSERT INTO `sys_job_log` VALUES (80, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:30');
INSERT INTO `sys_job_log` VALUES (81, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:31');
INSERT INTO `sys_job_log` VALUES (82, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:32');
INSERT INTO `sys_job_log` VALUES (83, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:33');
INSERT INTO `sys_job_log` VALUES (84, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:34');
INSERT INTO `sys_job_log` VALUES (85, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:35');
INSERT INTO `sys_job_log` VALUES (86, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:36');
INSERT INTO `sys_job_log` VALUES (87, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:37');
INSERT INTO `sys_job_log` VALUES (88, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:38');
INSERT INTO `sys_job_log` VALUES (89, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:39');
INSERT INTO `sys_job_log` VALUES (90, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:40');
INSERT INTO `sys_job_log` VALUES (91, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:41');
INSERT INTO `sys_job_log` VALUES (92, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:42');
INSERT INTO `sys_job_log` VALUES (93, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:43');
INSERT INTO `sys_job_log` VALUES (94, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:44');
INSERT INTO `sys_job_log` VALUES (95, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:45');
INSERT INTO `sys_job_log` VALUES (96, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:46');
INSERT INTO `sys_job_log` VALUES (97, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:47');
INSERT INTO `sys_job_log` VALUES (98, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:48');
INSERT INTO `sys_job_log` VALUES (99, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:49');
INSERT INTO `sys_job_log` VALUES (100, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:50');
INSERT INTO `sys_job_log` VALUES (101, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:51');
INSERT INTO `sys_job_log` VALUES (102, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:52');
INSERT INTO `sys_job_log` VALUES (103, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:53');
INSERT INTO `sys_job_log` VALUES (104, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:54');
INSERT INTO `sys_job_log` VALUES (105, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 07:32:55');
INSERT INTO `sys_job_log` VALUES (106, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:56');
INSERT INTO `sys_job_log` VALUES (107, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:32:57');
INSERT INTO `sys_job_log` VALUES (108, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:58');
INSERT INTO `sys_job_log` VALUES (109, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:32:59');
INSERT INTO `sys_job_log` VALUES (110, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:00');
INSERT INTO `sys_job_log` VALUES (111, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:01');
INSERT INTO `sys_job_log` VALUES (112, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:02');
INSERT INTO `sys_job_log` VALUES (113, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:03');
INSERT INTO `sys_job_log` VALUES (114, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:04');
INSERT INTO `sys_job_log` VALUES (115, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:05');
INSERT INTO `sys_job_log` VALUES (116, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:06');
INSERT INTO `sys_job_log` VALUES (117, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:07');
INSERT INTO `sys_job_log` VALUES (118, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:08');
INSERT INTO `sys_job_log` VALUES (119, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:09');
INSERT INTO `sys_job_log` VALUES (120, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:10');
INSERT INTO `sys_job_log` VALUES (121, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:11');
INSERT INTO `sys_job_log` VALUES (122, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:12');
INSERT INTO `sys_job_log` VALUES (123, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:13');
INSERT INTO `sys_job_log` VALUES (124, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:14');
INSERT INTO `sys_job_log` VALUES (125, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:15');
INSERT INTO `sys_job_log` VALUES (126, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:16');
INSERT INTO `sys_job_log` VALUES (127, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:17');
INSERT INTO `sys_job_log` VALUES (128, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:18');
INSERT INTO `sys_job_log` VALUES (129, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:19');
INSERT INTO `sys_job_log` VALUES (130, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:20');
INSERT INTO `sys_job_log` VALUES (131, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:21');
INSERT INTO `sys_job_log` VALUES (132, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:22');
INSERT INTO `sys_job_log` VALUES (133, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:23');
INSERT INTO `sys_job_log` VALUES (134, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:24');
INSERT INTO `sys_job_log` VALUES (135, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:25');
INSERT INTO `sys_job_log` VALUES (136, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:26');
INSERT INTO `sys_job_log` VALUES (137, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:27');
INSERT INTO `sys_job_log` VALUES (138, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:28');
INSERT INTO `sys_job_log` VALUES (139, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:29');
INSERT INTO `sys_job_log` VALUES (140, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:30');
INSERT INTO `sys_job_log` VALUES (141, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:31');
INSERT INTO `sys_job_log` VALUES (142, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:32');
INSERT INTO `sys_job_log` VALUES (143, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:33');
INSERT INTO `sys_job_log` VALUES (144, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:34');
INSERT INTO `sys_job_log` VALUES (145, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:35');
INSERT INTO `sys_job_log` VALUES (146, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:36');
INSERT INTO `sys_job_log` VALUES (147, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:37');
INSERT INTO `sys_job_log` VALUES (148, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:38');
INSERT INTO `sys_job_log` VALUES (149, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:39');
INSERT INTO `sys_job_log` VALUES (150, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:40');
INSERT INTO `sys_job_log` VALUES (151, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:41');
INSERT INTO `sys_job_log` VALUES (152, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:42');
INSERT INTO `sys_job_log` VALUES (153, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:43');
INSERT INTO `sys_job_log` VALUES (154, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:44');
INSERT INTO `sys_job_log` VALUES (155, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:45');
INSERT INTO `sys_job_log` VALUES (156, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:46');
INSERT INTO `sys_job_log` VALUES (157, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:47');
INSERT INTO `sys_job_log` VALUES (158, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:48');
INSERT INTO `sys_job_log` VALUES (159, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:49');
INSERT INTO `sys_job_log` VALUES (160, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:50');
INSERT INTO `sys_job_log` VALUES (161, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:51');
INSERT INTO `sys_job_log` VALUES (162, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:52');
INSERT INTO `sys_job_log` VALUES (163, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:33:53');
INSERT INTO `sys_job_log` VALUES (164, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:54');
INSERT INTO `sys_job_log` VALUES (165, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:55');
INSERT INTO `sys_job_log` VALUES (166, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:56');
INSERT INTO `sys_job_log` VALUES (167, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:57');
INSERT INTO `sys_job_log` VALUES (168, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:58');
INSERT INTO `sys_job_log` VALUES (169, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:33:59');
INSERT INTO `sys_job_log` VALUES (170, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:00');
INSERT INTO `sys_job_log` VALUES (171, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:01');
INSERT INTO `sys_job_log` VALUES (172, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:02');
INSERT INTO `sys_job_log` VALUES (173, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:03');
INSERT INTO `sys_job_log` VALUES (174, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:04');
INSERT INTO `sys_job_log` VALUES (175, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:05');
INSERT INTO `sys_job_log` VALUES (176, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:06');
INSERT INTO `sys_job_log` VALUES (177, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:07');
INSERT INTO `sys_job_log` VALUES (178, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:08');
INSERT INTO `sys_job_log` VALUES (179, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:09');
INSERT INTO `sys_job_log` VALUES (180, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:10');
INSERT INTO `sys_job_log` VALUES (181, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:11');
INSERT INTO `sys_job_log` VALUES (182, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:12');
INSERT INTO `sys_job_log` VALUES (183, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:13');
INSERT INTO `sys_job_log` VALUES (184, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:14');
INSERT INTO `sys_job_log` VALUES (185, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:15');
INSERT INTO `sys_job_log` VALUES (186, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:16');
INSERT INTO `sys_job_log` VALUES (187, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:17');
INSERT INTO `sys_job_log` VALUES (188, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:18');
INSERT INTO `sys_job_log` VALUES (189, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:19');
INSERT INTO `sys_job_log` VALUES (190, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:20');
INSERT INTO `sys_job_log` VALUES (191, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:21');
INSERT INTO `sys_job_log` VALUES (192, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:22');
INSERT INTO `sys_job_log` VALUES (193, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:23');
INSERT INTO `sys_job_log` VALUES (194, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:24');
INSERT INTO `sys_job_log` VALUES (195, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:25');
INSERT INTO `sys_job_log` VALUES (196, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:26');
INSERT INTO `sys_job_log` VALUES (197, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:27');
INSERT INTO `sys_job_log` VALUES (198, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:28');
INSERT INTO `sys_job_log` VALUES (199, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:29');
INSERT INTO `sys_job_log` VALUES (200, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:30');
INSERT INTO `sys_job_log` VALUES (201, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:31');
INSERT INTO `sys_job_log` VALUES (202, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:32');
INSERT INTO `sys_job_log` VALUES (203, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:33');
INSERT INTO `sys_job_log` VALUES (204, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:34');
INSERT INTO `sys_job_log` VALUES (205, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 07:34:35');
INSERT INTO `sys_job_log` VALUES (206, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:36');
INSERT INTO `sys_job_log` VALUES (207, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:37');
INSERT INTO `sys_job_log` VALUES (208, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:38');
INSERT INTO `sys_job_log` VALUES (209, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 07:34:39');
INSERT INTO `sys_job_log` VALUES (210, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:40');
INSERT INTO `sys_job_log` VALUES (211, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:41');
INSERT INTO `sys_job_log` VALUES (212, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:42');
INSERT INTO `sys_job_log` VALUES (213, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 07:34:43');
INSERT INTO `sys_job_log` VALUES (214, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：4毫秒', '0', '', '2023-03-17 18:11:46');
INSERT INTO `sys_job_log` VALUES (215, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:11:46');
INSERT INTO `sys_job_log` VALUES (216, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:46');
INSERT INTO `sys_job_log` VALUES (217, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:46');
INSERT INTO `sys_job_log` VALUES (218, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:47');
INSERT INTO `sys_job_log` VALUES (219, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:11:48');
INSERT INTO `sys_job_log` VALUES (220, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:49');
INSERT INTO `sys_job_log` VALUES (221, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:50');
INSERT INTO `sys_job_log` VALUES (222, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:51');
INSERT INTO `sys_job_log` VALUES (223, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:52');
INSERT INTO `sys_job_log` VALUES (224, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:53');
INSERT INTO `sys_job_log` VALUES (225, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:54');
INSERT INTO `sys_job_log` VALUES (226, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:55');
INSERT INTO `sys_job_log` VALUES (227, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:56');
INSERT INTO `sys_job_log` VALUES (228, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:57');
INSERT INTO `sys_job_log` VALUES (229, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:11:58');
INSERT INTO `sys_job_log` VALUES (230, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:11:59');
INSERT INTO `sys_job_log` VALUES (231, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:00');
INSERT INTO `sys_job_log` VALUES (232, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:01');
INSERT INTO `sys_job_log` VALUES (233, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:02');
INSERT INTO `sys_job_log` VALUES (234, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:03');
INSERT INTO `sys_job_log` VALUES (235, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:04');
INSERT INTO `sys_job_log` VALUES (236, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:05');
INSERT INTO `sys_job_log` VALUES (237, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:06');
INSERT INTO `sys_job_log` VALUES (238, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:07');
INSERT INTO `sys_job_log` VALUES (239, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:08');
INSERT INTO `sys_job_log` VALUES (240, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:09');
INSERT INTO `sys_job_log` VALUES (241, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:10');
INSERT INTO `sys_job_log` VALUES (242, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:11');
INSERT INTO `sys_job_log` VALUES (243, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:12');
INSERT INTO `sys_job_log` VALUES (244, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:13');
INSERT INTO `sys_job_log` VALUES (245, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:14');
INSERT INTO `sys_job_log` VALUES (246, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:15');
INSERT INTO `sys_job_log` VALUES (247, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:16');
INSERT INTO `sys_job_log` VALUES (248, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:17');
INSERT INTO `sys_job_log` VALUES (249, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:18');
INSERT INTO `sys_job_log` VALUES (250, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:19');
INSERT INTO `sys_job_log` VALUES (251, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:20');
INSERT INTO `sys_job_log` VALUES (252, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:21');
INSERT INTO `sys_job_log` VALUES (253, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:22');
INSERT INTO `sys_job_log` VALUES (254, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:23');
INSERT INTO `sys_job_log` VALUES (255, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:24');
INSERT INTO `sys_job_log` VALUES (256, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:25');
INSERT INTO `sys_job_log` VALUES (257, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:26');
INSERT INTO `sys_job_log` VALUES (258, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:27');
INSERT INTO `sys_job_log` VALUES (259, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:28');
INSERT INTO `sys_job_log` VALUES (260, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:29');
INSERT INTO `sys_job_log` VALUES (261, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：4毫秒', '0', '', '2023-03-17 18:12:30');
INSERT INTO `sys_job_log` VALUES (262, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:31');
INSERT INTO `sys_job_log` VALUES (263, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:32');
INSERT INTO `sys_job_log` VALUES (264, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:33');
INSERT INTO `sys_job_log` VALUES (265, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:34');
INSERT INTO `sys_job_log` VALUES (266, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:35');
INSERT INTO `sys_job_log` VALUES (267, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:36');
INSERT INTO `sys_job_log` VALUES (268, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:37');
INSERT INTO `sys_job_log` VALUES (269, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:38');
INSERT INTO `sys_job_log` VALUES (270, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:39');
INSERT INTO `sys_job_log` VALUES (271, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:40');
INSERT INTO `sys_job_log` VALUES (272, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:41');
INSERT INTO `sys_job_log` VALUES (273, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:42');
INSERT INTO `sys_job_log` VALUES (274, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:43');
INSERT INTO `sys_job_log` VALUES (275, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:44');
INSERT INTO `sys_job_log` VALUES (276, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:45');
INSERT INTO `sys_job_log` VALUES (277, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:46');
INSERT INTO `sys_job_log` VALUES (278, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:47');
INSERT INTO `sys_job_log` VALUES (279, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:48');
INSERT INTO `sys_job_log` VALUES (280, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:49');
INSERT INTO `sys_job_log` VALUES (281, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:50');
INSERT INTO `sys_job_log` VALUES (282, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:51');
INSERT INTO `sys_job_log` VALUES (283, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:52');
INSERT INTO `sys_job_log` VALUES (284, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:53');
INSERT INTO `sys_job_log` VALUES (285, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:54');
INSERT INTO `sys_job_log` VALUES (286, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:12:55');
INSERT INTO `sys_job_log` VALUES (287, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:56');
INSERT INTO `sys_job_log` VALUES (288, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:57');
INSERT INTO `sys_job_log` VALUES (289, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:58');
INSERT INTO `sys_job_log` VALUES (290, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:12:59');
INSERT INTO `sys_job_log` VALUES (291, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:00');
INSERT INTO `sys_job_log` VALUES (292, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:01');
INSERT INTO `sys_job_log` VALUES (293, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:02');
INSERT INTO `sys_job_log` VALUES (294, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:03');
INSERT INTO `sys_job_log` VALUES (295, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:04');
INSERT INTO `sys_job_log` VALUES (296, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:05');
INSERT INTO `sys_job_log` VALUES (297, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:06');
INSERT INTO `sys_job_log` VALUES (298, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:07');
INSERT INTO `sys_job_log` VALUES (299, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:08');
INSERT INTO `sys_job_log` VALUES (300, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:09');
INSERT INTO `sys_job_log` VALUES (301, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:10');
INSERT INTO `sys_job_log` VALUES (302, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:11');
INSERT INTO `sys_job_log` VALUES (303, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:12');
INSERT INTO `sys_job_log` VALUES (304, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:13');
INSERT INTO `sys_job_log` VALUES (305, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：5毫秒', '0', '', '2023-03-17 18:13:14');
INSERT INTO `sys_job_log` VALUES (306, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:15');
INSERT INTO `sys_job_log` VALUES (307, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:16');
INSERT INTO `sys_job_log` VALUES (308, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:17');
INSERT INTO `sys_job_log` VALUES (309, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:18');
INSERT INTO `sys_job_log` VALUES (310, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:19');
INSERT INTO `sys_job_log` VALUES (311, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:20');
INSERT INTO `sys_job_log` VALUES (312, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:21');
INSERT INTO `sys_job_log` VALUES (313, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:22');
INSERT INTO `sys_job_log` VALUES (314, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:23');
INSERT INTO `sys_job_log` VALUES (315, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:24');
INSERT INTO `sys_job_log` VALUES (316, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:25');
INSERT INTO `sys_job_log` VALUES (317, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:26');
INSERT INTO `sys_job_log` VALUES (318, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:27');
INSERT INTO `sys_job_log` VALUES (319, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:28');
INSERT INTO `sys_job_log` VALUES (320, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:29');
INSERT INTO `sys_job_log` VALUES (321, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:30');
INSERT INTO `sys_job_log` VALUES (322, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:31');
INSERT INTO `sys_job_log` VALUES (323, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:32');
INSERT INTO `sys_job_log` VALUES (324, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:33');
INSERT INTO `sys_job_log` VALUES (325, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:34');
INSERT INTO `sys_job_log` VALUES (326, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:35');
INSERT INTO `sys_job_log` VALUES (327, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:36');
INSERT INTO `sys_job_log` VALUES (328, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:37');
INSERT INTO `sys_job_log` VALUES (329, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:38');
INSERT INTO `sys_job_log` VALUES (330, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:39');
INSERT INTO `sys_job_log` VALUES (331, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:40');
INSERT INTO `sys_job_log` VALUES (332, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:41');
INSERT INTO `sys_job_log` VALUES (333, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:42');
INSERT INTO `sys_job_log` VALUES (334, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:13:43');
INSERT INTO `sys_job_log` VALUES (335, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:44');
INSERT INTO `sys_job_log` VALUES (336, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:45');
INSERT INTO `sys_job_log` VALUES (337, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:46');
INSERT INTO `sys_job_log` VALUES (338, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:47');
INSERT INTO `sys_job_log` VALUES (339, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:48');
INSERT INTO `sys_job_log` VALUES (340, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:49');
INSERT INTO `sys_job_log` VALUES (341, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:50');
INSERT INTO `sys_job_log` VALUES (342, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:51');
INSERT INTO `sys_job_log` VALUES (343, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:52');
INSERT INTO `sys_job_log` VALUES (344, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:53');
INSERT INTO `sys_job_log` VALUES (345, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:54');
INSERT INTO `sys_job_log` VALUES (346, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:55');
INSERT INTO `sys_job_log` VALUES (347, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:56');
INSERT INTO `sys_job_log` VALUES (348, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:57');
INSERT INTO `sys_job_log` VALUES (349, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:58');
INSERT INTO `sys_job_log` VALUES (350, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:13:59');
INSERT INTO `sys_job_log` VALUES (351, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:00');
INSERT INTO `sys_job_log` VALUES (352, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:01');
INSERT INTO `sys_job_log` VALUES (353, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:02');
INSERT INTO `sys_job_log` VALUES (354, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:03');
INSERT INTO `sys_job_log` VALUES (355, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:04');
INSERT INTO `sys_job_log` VALUES (356, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:05');
INSERT INTO `sys_job_log` VALUES (357, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:06');
INSERT INTO `sys_job_log` VALUES (358, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:07');
INSERT INTO `sys_job_log` VALUES (359, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:08');
INSERT INTO `sys_job_log` VALUES (360, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:09');
INSERT INTO `sys_job_log` VALUES (361, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:10');
INSERT INTO `sys_job_log` VALUES (362, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:11');
INSERT INTO `sys_job_log` VALUES (363, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:12');
INSERT INTO `sys_job_log` VALUES (364, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:13');
INSERT INTO `sys_job_log` VALUES (365, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:14');
INSERT INTO `sys_job_log` VALUES (366, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:15');
INSERT INTO `sys_job_log` VALUES (367, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:16');
INSERT INTO `sys_job_log` VALUES (368, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:17');
INSERT INTO `sys_job_log` VALUES (369, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:18');
INSERT INTO `sys_job_log` VALUES (370, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:19');
INSERT INTO `sys_job_log` VALUES (371, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:20');
INSERT INTO `sys_job_log` VALUES (372, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:21');
INSERT INTO `sys_job_log` VALUES (373, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:22');
INSERT INTO `sys_job_log` VALUES (374, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:23');
INSERT INTO `sys_job_log` VALUES (375, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:24');
INSERT INTO `sys_job_log` VALUES (376, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:25');
INSERT INTO `sys_job_log` VALUES (377, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:26');
INSERT INTO `sys_job_log` VALUES (378, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:27');
INSERT INTO `sys_job_log` VALUES (379, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:28');
INSERT INTO `sys_job_log` VALUES (380, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:29');
INSERT INTO `sys_job_log` VALUES (381, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:30');
INSERT INTO `sys_job_log` VALUES (382, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:31');
INSERT INTO `sys_job_log` VALUES (383, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:32');
INSERT INTO `sys_job_log` VALUES (384, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:33');
INSERT INTO `sys_job_log` VALUES (385, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:34');
INSERT INTO `sys_job_log` VALUES (386, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:35');
INSERT INTO `sys_job_log` VALUES (387, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:36');
INSERT INTO `sys_job_log` VALUES (388, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:37');
INSERT INTO `sys_job_log` VALUES (389, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:38');
INSERT INTO `sys_job_log` VALUES (390, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:39');
INSERT INTO `sys_job_log` VALUES (391, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:40');
INSERT INTO `sys_job_log` VALUES (392, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:41');
INSERT INTO `sys_job_log` VALUES (393, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:42');
INSERT INTO `sys_job_log` VALUES (394, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:43');
INSERT INTO `sys_job_log` VALUES (395, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:44');
INSERT INTO `sys_job_log` VALUES (396, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:45');
INSERT INTO `sys_job_log` VALUES (397, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:46');
INSERT INTO `sys_job_log` VALUES (398, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:47');
INSERT INTO `sys_job_log` VALUES (399, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:48');
INSERT INTO `sys_job_log` VALUES (400, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:49');
INSERT INTO `sys_job_log` VALUES (401, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:50');
INSERT INTO `sys_job_log` VALUES (402, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:51');
INSERT INTO `sys_job_log` VALUES (403, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:52');
INSERT INTO `sys_job_log` VALUES (404, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:53');
INSERT INTO `sys_job_log` VALUES (405, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:54');
INSERT INTO `sys_job_log` VALUES (406, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:55');
INSERT INTO `sys_job_log` VALUES (407, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:56');
INSERT INTO `sys_job_log` VALUES (408, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:57');
INSERT INTO `sys_job_log` VALUES (409, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:14:58');
INSERT INTO `sys_job_log` VALUES (410, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:14:59');
INSERT INTO `sys_job_log` VALUES (411, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:00');
INSERT INTO `sys_job_log` VALUES (412, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:01');
INSERT INTO `sys_job_log` VALUES (413, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:02');
INSERT INTO `sys_job_log` VALUES (414, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:03');
INSERT INTO `sys_job_log` VALUES (415, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:04');
INSERT INTO `sys_job_log` VALUES (416, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:05');
INSERT INTO `sys_job_log` VALUES (417, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:06');
INSERT INTO `sys_job_log` VALUES (418, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:07');
INSERT INTO `sys_job_log` VALUES (419, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:08');
INSERT INTO `sys_job_log` VALUES (420, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:09');
INSERT INTO `sys_job_log` VALUES (421, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:10');
INSERT INTO `sys_job_log` VALUES (422, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:11');
INSERT INTO `sys_job_log` VALUES (423, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:12');
INSERT INTO `sys_job_log` VALUES (424, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:13');
INSERT INTO `sys_job_log` VALUES (425, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:14');
INSERT INTO `sys_job_log` VALUES (426, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:15');
INSERT INTO `sys_job_log` VALUES (427, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:16');
INSERT INTO `sys_job_log` VALUES (428, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:17');
INSERT INTO `sys_job_log` VALUES (429, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:18');
INSERT INTO `sys_job_log` VALUES (430, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:19');
INSERT INTO `sys_job_log` VALUES (431, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:20');
INSERT INTO `sys_job_log` VALUES (432, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:21');
INSERT INTO `sys_job_log` VALUES (433, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:22');
INSERT INTO `sys_job_log` VALUES (434, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:23');
INSERT INTO `sys_job_log` VALUES (435, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:24');
INSERT INTO `sys_job_log` VALUES (436, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:25');
INSERT INTO `sys_job_log` VALUES (437, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:26');
INSERT INTO `sys_job_log` VALUES (438, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:27');
INSERT INTO `sys_job_log` VALUES (439, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:28');
INSERT INTO `sys_job_log` VALUES (440, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:29');
INSERT INTO `sys_job_log` VALUES (441, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:30');
INSERT INTO `sys_job_log` VALUES (442, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:31');
INSERT INTO `sys_job_log` VALUES (443, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:32');
INSERT INTO `sys_job_log` VALUES (444, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:33');
INSERT INTO `sys_job_log` VALUES (445, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:34');
INSERT INTO `sys_job_log` VALUES (446, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:35');
INSERT INTO `sys_job_log` VALUES (447, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:36');
INSERT INTO `sys_job_log` VALUES (448, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:37');
INSERT INTO `sys_job_log` VALUES (449, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:38');
INSERT INTO `sys_job_log` VALUES (450, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:39');
INSERT INTO `sys_job_log` VALUES (451, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:40');
INSERT INTO `sys_job_log` VALUES (452, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:41');
INSERT INTO `sys_job_log` VALUES (453, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:42');
INSERT INTO `sys_job_log` VALUES (454, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:43');
INSERT INTO `sys_job_log` VALUES (455, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:44');
INSERT INTO `sys_job_log` VALUES (456, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:45');
INSERT INTO `sys_job_log` VALUES (457, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:46');
INSERT INTO `sys_job_log` VALUES (458, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:47');
INSERT INTO `sys_job_log` VALUES (459, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:48');
INSERT INTO `sys_job_log` VALUES (460, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:49');
INSERT INTO `sys_job_log` VALUES (461, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:50');
INSERT INTO `sys_job_log` VALUES (462, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:51');
INSERT INTO `sys_job_log` VALUES (463, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:52');
INSERT INTO `sys_job_log` VALUES (464, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:53');
INSERT INTO `sys_job_log` VALUES (465, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:54');
INSERT INTO `sys_job_log` VALUES (466, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:55');
INSERT INTO `sys_job_log` VALUES (467, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:56');
INSERT INTO `sys_job_log` VALUES (468, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:15:57');
INSERT INTO `sys_job_log` VALUES (469, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:58');
INSERT INTO `sys_job_log` VALUES (470, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:15:59');
INSERT INTO `sys_job_log` VALUES (471, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:00');
INSERT INTO `sys_job_log` VALUES (472, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:01');
INSERT INTO `sys_job_log` VALUES (473, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:02');
INSERT INTO `sys_job_log` VALUES (474, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:03');
INSERT INTO `sys_job_log` VALUES (475, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:04');
INSERT INTO `sys_job_log` VALUES (476, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:05');
INSERT INTO `sys_job_log` VALUES (477, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:06');
INSERT INTO `sys_job_log` VALUES (478, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:07');
INSERT INTO `sys_job_log` VALUES (479, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:08');
INSERT INTO `sys_job_log` VALUES (480, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:09');
INSERT INTO `sys_job_log` VALUES (481, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:10');
INSERT INTO `sys_job_log` VALUES (482, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:11');
INSERT INTO `sys_job_log` VALUES (483, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:12');
INSERT INTO `sys_job_log` VALUES (484, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:13');
INSERT INTO `sys_job_log` VALUES (485, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:14');
INSERT INTO `sys_job_log` VALUES (486, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:15');
INSERT INTO `sys_job_log` VALUES (487, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:16');
INSERT INTO `sys_job_log` VALUES (488, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:17');
INSERT INTO `sys_job_log` VALUES (489, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:18');
INSERT INTO `sys_job_log` VALUES (490, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:19');
INSERT INTO `sys_job_log` VALUES (491, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:20');
INSERT INTO `sys_job_log` VALUES (492, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:21');
INSERT INTO `sys_job_log` VALUES (493, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:22');
INSERT INTO `sys_job_log` VALUES (494, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:23');
INSERT INTO `sys_job_log` VALUES (495, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:24');
INSERT INTO `sys_job_log` VALUES (496, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:25');
INSERT INTO `sys_job_log` VALUES (497, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:26');
INSERT INTO `sys_job_log` VALUES (498, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:27');
INSERT INTO `sys_job_log` VALUES (499, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:28');
INSERT INTO `sys_job_log` VALUES (500, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:29');
INSERT INTO `sys_job_log` VALUES (501, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:30');
INSERT INTO `sys_job_log` VALUES (502, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:31');
INSERT INTO `sys_job_log` VALUES (503, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:32');
INSERT INTO `sys_job_log` VALUES (504, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:33');
INSERT INTO `sys_job_log` VALUES (505, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:34');
INSERT INTO `sys_job_log` VALUES (506, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:35');
INSERT INTO `sys_job_log` VALUES (507, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:36');
INSERT INTO `sys_job_log` VALUES (508, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:37');
INSERT INTO `sys_job_log` VALUES (509, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:38');
INSERT INTO `sys_job_log` VALUES (510, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:39');
INSERT INTO `sys_job_log` VALUES (511, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:40');
INSERT INTO `sys_job_log` VALUES (512, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:41');
INSERT INTO `sys_job_log` VALUES (513, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:42');
INSERT INTO `sys_job_log` VALUES (514, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:43');
INSERT INTO `sys_job_log` VALUES (515, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:44');
INSERT INTO `sys_job_log` VALUES (516, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:45');
INSERT INTO `sys_job_log` VALUES (517, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:46');
INSERT INTO `sys_job_log` VALUES (518, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:47');
INSERT INTO `sys_job_log` VALUES (519, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:48');
INSERT INTO `sys_job_log` VALUES (520, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:49');
INSERT INTO `sys_job_log` VALUES (521, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:50');
INSERT INTO `sys_job_log` VALUES (522, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:51');
INSERT INTO `sys_job_log` VALUES (523, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:52');
INSERT INTO `sys_job_log` VALUES (524, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:53');
INSERT INTO `sys_job_log` VALUES (525, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:54');
INSERT INTO `sys_job_log` VALUES (526, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:16:55');
INSERT INTO `sys_job_log` VALUES (527, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:56');
INSERT INTO `sys_job_log` VALUES (528, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:57');
INSERT INTO `sys_job_log` VALUES (529, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:58');
INSERT INTO `sys_job_log` VALUES (530, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:16:59');
INSERT INTO `sys_job_log` VALUES (531, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:00');
INSERT INTO `sys_job_log` VALUES (532, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:01');
INSERT INTO `sys_job_log` VALUES (533, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:02');
INSERT INTO `sys_job_log` VALUES (534, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:03');
INSERT INTO `sys_job_log` VALUES (535, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:17:04');
INSERT INTO `sys_job_log` VALUES (536, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:05');
INSERT INTO `sys_job_log` VALUES (537, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:06');
INSERT INTO `sys_job_log` VALUES (538, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:07');
INSERT INTO `sys_job_log` VALUES (539, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:08');
INSERT INTO `sys_job_log` VALUES (540, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:09');
INSERT INTO `sys_job_log` VALUES (541, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:10');
INSERT INTO `sys_job_log` VALUES (542, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:11');
INSERT INTO `sys_job_log` VALUES (543, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:12');
INSERT INTO `sys_job_log` VALUES (544, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:13');
INSERT INTO `sys_job_log` VALUES (545, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:14');
INSERT INTO `sys_job_log` VALUES (546, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:15');
INSERT INTO `sys_job_log` VALUES (547, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:16');
INSERT INTO `sys_job_log` VALUES (548, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:17');
INSERT INTO `sys_job_log` VALUES (549, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:18');
INSERT INTO `sys_job_log` VALUES (550, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:19');
INSERT INTO `sys_job_log` VALUES (551, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:20');
INSERT INTO `sys_job_log` VALUES (552, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:17:21');
INSERT INTO `sys_job_log` VALUES (553, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:22');
INSERT INTO `sys_job_log` VALUES (554, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:23');
INSERT INTO `sys_job_log` VALUES (555, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:24');
INSERT INTO `sys_job_log` VALUES (556, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:25');
INSERT INTO `sys_job_log` VALUES (557, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:26');
INSERT INTO `sys_job_log` VALUES (558, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:27');
INSERT INTO `sys_job_log` VALUES (559, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:28');
INSERT INTO `sys_job_log` VALUES (560, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:29');
INSERT INTO `sys_job_log` VALUES (561, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:30');
INSERT INTO `sys_job_log` VALUES (562, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:31');
INSERT INTO `sys_job_log` VALUES (563, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:32');
INSERT INTO `sys_job_log` VALUES (564, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:33');
INSERT INTO `sys_job_log` VALUES (565, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:34');
INSERT INTO `sys_job_log` VALUES (566, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:35');
INSERT INTO `sys_job_log` VALUES (567, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:36');
INSERT INTO `sys_job_log` VALUES (568, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:37');
INSERT INTO `sys_job_log` VALUES (569, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:38');
INSERT INTO `sys_job_log` VALUES (570, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:39');
INSERT INTO `sys_job_log` VALUES (571, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:40');
INSERT INTO `sys_job_log` VALUES (572, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:41');
INSERT INTO `sys_job_log` VALUES (573, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:42');
INSERT INTO `sys_job_log` VALUES (574, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:43');
INSERT INTO `sys_job_log` VALUES (575, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:44');
INSERT INTO `sys_job_log` VALUES (576, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:45');
INSERT INTO `sys_job_log` VALUES (577, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:46');
INSERT INTO `sys_job_log` VALUES (578, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:17:47');
INSERT INTO `sys_job_log` VALUES (579, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:48');
INSERT INTO `sys_job_log` VALUES (580, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:49');
INSERT INTO `sys_job_log` VALUES (581, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:50');
INSERT INTO `sys_job_log` VALUES (582, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:51');
INSERT INTO `sys_job_log` VALUES (583, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:52');
INSERT INTO `sys_job_log` VALUES (584, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:53');
INSERT INTO `sys_job_log` VALUES (585, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:54');
INSERT INTO `sys_job_log` VALUES (586, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:55');
INSERT INTO `sys_job_log` VALUES (587, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:56');
INSERT INTO `sys_job_log` VALUES (588, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:57');
INSERT INTO `sys_job_log` VALUES (589, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:58');
INSERT INTO `sys_job_log` VALUES (590, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:17:59');
INSERT INTO `sys_job_log` VALUES (591, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:00');
INSERT INTO `sys_job_log` VALUES (592, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:01');
INSERT INTO `sys_job_log` VALUES (593, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:02');
INSERT INTO `sys_job_log` VALUES (594, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:03');
INSERT INTO `sys_job_log` VALUES (595, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:04');
INSERT INTO `sys_job_log` VALUES (596, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:05');
INSERT INTO `sys_job_log` VALUES (597, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:06');
INSERT INTO `sys_job_log` VALUES (598, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:07');
INSERT INTO `sys_job_log` VALUES (599, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:08');
INSERT INTO `sys_job_log` VALUES (600, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:09');
INSERT INTO `sys_job_log` VALUES (601, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:10');
INSERT INTO `sys_job_log` VALUES (602, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:11');
INSERT INTO `sys_job_log` VALUES (603, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:12');
INSERT INTO `sys_job_log` VALUES (604, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:13');
INSERT INTO `sys_job_log` VALUES (605, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:14');
INSERT INTO `sys_job_log` VALUES (606, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:15');
INSERT INTO `sys_job_log` VALUES (607, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:16');
INSERT INTO `sys_job_log` VALUES (608, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:17');
INSERT INTO `sys_job_log` VALUES (609, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:18');
INSERT INTO `sys_job_log` VALUES (610, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:19');
INSERT INTO `sys_job_log` VALUES (611, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:20');
INSERT INTO `sys_job_log` VALUES (612, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:21');
INSERT INTO `sys_job_log` VALUES (613, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:22');
INSERT INTO `sys_job_log` VALUES (614, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:23');
INSERT INTO `sys_job_log` VALUES (615, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:24');
INSERT INTO `sys_job_log` VALUES (616, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:25');
INSERT INTO `sys_job_log` VALUES (617, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:26');
INSERT INTO `sys_job_log` VALUES (618, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:27');
INSERT INTO `sys_job_log` VALUES (619, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:28');
INSERT INTO `sys_job_log` VALUES (620, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:29');
INSERT INTO `sys_job_log` VALUES (621, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:30');
INSERT INTO `sys_job_log` VALUES (622, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:31');
INSERT INTO `sys_job_log` VALUES (623, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:32');
INSERT INTO `sys_job_log` VALUES (624, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:33');
INSERT INTO `sys_job_log` VALUES (625, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:34');
INSERT INTO `sys_job_log` VALUES (626, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:35');
INSERT INTO `sys_job_log` VALUES (627, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:36');
INSERT INTO `sys_job_log` VALUES (628, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:37');
INSERT INTO `sys_job_log` VALUES (629, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:38');
INSERT INTO `sys_job_log` VALUES (630, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:39');
INSERT INTO `sys_job_log` VALUES (631, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:40');
INSERT INTO `sys_job_log` VALUES (632, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:41');
INSERT INTO `sys_job_log` VALUES (633, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:42');
INSERT INTO `sys_job_log` VALUES (634, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:43');
INSERT INTO `sys_job_log` VALUES (635, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:44');
INSERT INTO `sys_job_log` VALUES (636, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:45');
INSERT INTO `sys_job_log` VALUES (637, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:46');
INSERT INTO `sys_job_log` VALUES (638, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:47');
INSERT INTO `sys_job_log` VALUES (639, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:48');
INSERT INTO `sys_job_log` VALUES (640, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:49');
INSERT INTO `sys_job_log` VALUES (641, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:50');
INSERT INTO `sys_job_log` VALUES (642, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:51');
INSERT INTO `sys_job_log` VALUES (643, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:52');
INSERT INTO `sys_job_log` VALUES (644, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:53');
INSERT INTO `sys_job_log` VALUES (645, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:54');
INSERT INTO `sys_job_log` VALUES (646, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:55');
INSERT INTO `sys_job_log` VALUES (647, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:56');
INSERT INTO `sys_job_log` VALUES (648, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:57');
INSERT INTO `sys_job_log` VALUES (649, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:18:58');
INSERT INTO `sys_job_log` VALUES (650, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:18:59');
INSERT INTO `sys_job_log` VALUES (651, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:00');
INSERT INTO `sys_job_log` VALUES (652, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:01');
INSERT INTO `sys_job_log` VALUES (653, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:02');
INSERT INTO `sys_job_log` VALUES (654, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:03');
INSERT INTO `sys_job_log` VALUES (655, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:04');
INSERT INTO `sys_job_log` VALUES (656, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:05');
INSERT INTO `sys_job_log` VALUES (657, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:06');
INSERT INTO `sys_job_log` VALUES (658, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:07');
INSERT INTO `sys_job_log` VALUES (659, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:08');
INSERT INTO `sys_job_log` VALUES (660, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:09');
INSERT INTO `sys_job_log` VALUES (661, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:10');
INSERT INTO `sys_job_log` VALUES (662, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:11');
INSERT INTO `sys_job_log` VALUES (663, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:12');
INSERT INTO `sys_job_log` VALUES (664, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：10毫秒', '0', '', '2023-03-17 18:19:17');
INSERT INTO `sys_job_log` VALUES (665, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:17');
INSERT INTO `sys_job_log` VALUES (666, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:18');
INSERT INTO `sys_job_log` VALUES (667, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:19:23');
INSERT INTO `sys_job_log` VALUES (668, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:23');
INSERT INTO `sys_job_log` VALUES (669, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:23');
INSERT INTO `sys_job_log` VALUES (670, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:19:24');
INSERT INTO `sys_job_log` VALUES (671, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:25');
INSERT INTO `sys_job_log` VALUES (672, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:26');
INSERT INTO `sys_job_log` VALUES (673, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:27');
INSERT INTO `sys_job_log` VALUES (674, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:28');
INSERT INTO `sys_job_log` VALUES (675, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:29');
INSERT INTO `sys_job_log` VALUES (676, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:30');
INSERT INTO `sys_job_log` VALUES (677, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:31');
INSERT INTO `sys_job_log` VALUES (678, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:32');
INSERT INTO `sys_job_log` VALUES (679, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:33');
INSERT INTO `sys_job_log` VALUES (680, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:34');
INSERT INTO `sys_job_log` VALUES (681, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:35');
INSERT INTO `sys_job_log` VALUES (682, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:36');
INSERT INTO `sys_job_log` VALUES (683, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:37');
INSERT INTO `sys_job_log` VALUES (684, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:19:38');
INSERT INTO `sys_job_log` VALUES (685, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:39');
INSERT INTO `sys_job_log` VALUES (686, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:40');
INSERT INTO `sys_job_log` VALUES (687, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:19:41');
INSERT INTO `sys_job_log` VALUES (688, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:42');
INSERT INTO `sys_job_log` VALUES (689, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:43');
INSERT INTO `sys_job_log` VALUES (690, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:44');
INSERT INTO `sys_job_log` VALUES (691, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:45');
INSERT INTO `sys_job_log` VALUES (692, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:46');
INSERT INTO `sys_job_log` VALUES (693, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:19:47');
INSERT INTO `sys_job_log` VALUES (694, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:19:51');
INSERT INTO `sys_job_log` VALUES (695, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 18:21:44');
INSERT INTO `sys_job_log` VALUES (696, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:44');
INSERT INTO `sys_job_log` VALUES (697, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:44');
INSERT INTO `sys_job_log` VALUES (698, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:21:45');
INSERT INTO `sys_job_log` VALUES (699, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:46');
INSERT INTO `sys_job_log` VALUES (700, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:47');
INSERT INTO `sys_job_log` VALUES (701, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:48');
INSERT INTO `sys_job_log` VALUES (702, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:49');
INSERT INTO `sys_job_log` VALUES (703, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:21:50');
INSERT INTO `sys_job_log` VALUES (704, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:51');
INSERT INTO `sys_job_log` VALUES (705, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:52');
INSERT INTO `sys_job_log` VALUES (706, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:53');
INSERT INTO `sys_job_log` VALUES (707, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:21:54');
INSERT INTO `sys_job_log` VALUES (708, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:55');
INSERT INTO `sys_job_log` VALUES (709, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:56');
INSERT INTO `sys_job_log` VALUES (710, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:57');
INSERT INTO `sys_job_log` VALUES (711, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:58');
INSERT INTO `sys_job_log` VALUES (712, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:21:59');
INSERT INTO `sys_job_log` VALUES (713, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:00');
INSERT INTO `sys_job_log` VALUES (714, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:01');
INSERT INTO `sys_job_log` VALUES (715, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:02');
INSERT INTO `sys_job_log` VALUES (716, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:03');
INSERT INTO `sys_job_log` VALUES (717, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:04');
INSERT INTO `sys_job_log` VALUES (718, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:05');
INSERT INTO `sys_job_log` VALUES (719, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:06');
INSERT INTO `sys_job_log` VALUES (720, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:07');
INSERT INTO `sys_job_log` VALUES (721, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:08');
INSERT INTO `sys_job_log` VALUES (722, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:09');
INSERT INTO `sys_job_log` VALUES (723, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:10');
INSERT INTO `sys_job_log` VALUES (724, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:11');
INSERT INTO `sys_job_log` VALUES (725, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:12');
INSERT INTO `sys_job_log` VALUES (726, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:13');
INSERT INTO `sys_job_log` VALUES (727, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:14');
INSERT INTO `sys_job_log` VALUES (728, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:15');
INSERT INTO `sys_job_log` VALUES (729, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:16');
INSERT INTO `sys_job_log` VALUES (730, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:17');
INSERT INTO `sys_job_log` VALUES (731, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:18');
INSERT INTO `sys_job_log` VALUES (732, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:19');
INSERT INTO `sys_job_log` VALUES (733, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:20');
INSERT INTO `sys_job_log` VALUES (734, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:21');
INSERT INTO `sys_job_log` VALUES (735, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:22');
INSERT INTO `sys_job_log` VALUES (736, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:23');
INSERT INTO `sys_job_log` VALUES (737, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:24');
INSERT INTO `sys_job_log` VALUES (738, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:25');
INSERT INTO `sys_job_log` VALUES (739, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:26');
INSERT INTO `sys_job_log` VALUES (740, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:27');
INSERT INTO `sys_job_log` VALUES (741, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:28');
INSERT INTO `sys_job_log` VALUES (742, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:29');
INSERT INTO `sys_job_log` VALUES (743, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:30');
INSERT INTO `sys_job_log` VALUES (744, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:31');
INSERT INTO `sys_job_log` VALUES (745, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:32');
INSERT INTO `sys_job_log` VALUES (746, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:33');
INSERT INTO `sys_job_log` VALUES (747, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:34');
INSERT INTO `sys_job_log` VALUES (748, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:35');
INSERT INTO `sys_job_log` VALUES (749, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:36');
INSERT INTO `sys_job_log` VALUES (750, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:37');
INSERT INTO `sys_job_log` VALUES (751, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:38');
INSERT INTO `sys_job_log` VALUES (752, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:39');
INSERT INTO `sys_job_log` VALUES (753, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:40');
INSERT INTO `sys_job_log` VALUES (754, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:41');
INSERT INTO `sys_job_log` VALUES (755, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:42');
INSERT INTO `sys_job_log` VALUES (756, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:43');
INSERT INTO `sys_job_log` VALUES (757, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:44');
INSERT INTO `sys_job_log` VALUES (758, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:45');
INSERT INTO `sys_job_log` VALUES (759, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:46');
INSERT INTO `sys_job_log` VALUES (760, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:47');
INSERT INTO `sys_job_log` VALUES (761, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:48');
INSERT INTO `sys_job_log` VALUES (762, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:49');
INSERT INTO `sys_job_log` VALUES (763, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:50');
INSERT INTO `sys_job_log` VALUES (764, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:51');
INSERT INTO `sys_job_log` VALUES (765, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:52');
INSERT INTO `sys_job_log` VALUES (766, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:53');
INSERT INTO `sys_job_log` VALUES (767, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:54');
INSERT INTO `sys_job_log` VALUES (768, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:55');
INSERT INTO `sys_job_log` VALUES (769, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:56');
INSERT INTO `sys_job_log` VALUES (770, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:57');
INSERT INTO `sys_job_log` VALUES (771, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:22:58');
INSERT INTO `sys_job_log` VALUES (772, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:22:59');
INSERT INTO `sys_job_log` VALUES (773, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:00');
INSERT INTO `sys_job_log` VALUES (774, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:01');
INSERT INTO `sys_job_log` VALUES (775, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:02');
INSERT INTO `sys_job_log` VALUES (776, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:03');
INSERT INTO `sys_job_log` VALUES (777, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:04');
INSERT INTO `sys_job_log` VALUES (778, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:05');
INSERT INTO `sys_job_log` VALUES (779, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:06');
INSERT INTO `sys_job_log` VALUES (780, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:07');
INSERT INTO `sys_job_log` VALUES (781, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:08');
INSERT INTO `sys_job_log` VALUES (782, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:09');
INSERT INTO `sys_job_log` VALUES (783, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:10');
INSERT INTO `sys_job_log` VALUES (784, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:11');
INSERT INTO `sys_job_log` VALUES (785, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:12');
INSERT INTO `sys_job_log` VALUES (786, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:13');
INSERT INTO `sys_job_log` VALUES (787, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:14');
INSERT INTO `sys_job_log` VALUES (788, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:15');
INSERT INTO `sys_job_log` VALUES (789, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:16');
INSERT INTO `sys_job_log` VALUES (790, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:17');
INSERT INTO `sys_job_log` VALUES (791, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:18');
INSERT INTO `sys_job_log` VALUES (792, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:19');
INSERT INTO `sys_job_log` VALUES (793, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:20');
INSERT INTO `sys_job_log` VALUES (794, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:21');
INSERT INTO `sys_job_log` VALUES (795, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:22');
INSERT INTO `sys_job_log` VALUES (796, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:23');
INSERT INTO `sys_job_log` VALUES (797, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:24');
INSERT INTO `sys_job_log` VALUES (798, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:25');
INSERT INTO `sys_job_log` VALUES (799, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:26');
INSERT INTO `sys_job_log` VALUES (800, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:27');
INSERT INTO `sys_job_log` VALUES (801, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:28');
INSERT INTO `sys_job_log` VALUES (802, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:29');
INSERT INTO `sys_job_log` VALUES (803, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:30');
INSERT INTO `sys_job_log` VALUES (804, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:31');
INSERT INTO `sys_job_log` VALUES (805, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:32');
INSERT INTO `sys_job_log` VALUES (806, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:33');
INSERT INTO `sys_job_log` VALUES (807, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:34');
INSERT INTO `sys_job_log` VALUES (808, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:35');
INSERT INTO `sys_job_log` VALUES (809, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:36');
INSERT INTO `sys_job_log` VALUES (810, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:37');
INSERT INTO `sys_job_log` VALUES (811, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:38');
INSERT INTO `sys_job_log` VALUES (812, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:39');
INSERT INTO `sys_job_log` VALUES (813, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:40');
INSERT INTO `sys_job_log` VALUES (814, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:41');
INSERT INTO `sys_job_log` VALUES (815, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:42');
INSERT INTO `sys_job_log` VALUES (816, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:43');
INSERT INTO `sys_job_log` VALUES (817, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:44');
INSERT INTO `sys_job_log` VALUES (818, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:45');
INSERT INTO `sys_job_log` VALUES (819, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:46');
INSERT INTO `sys_job_log` VALUES (820, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:47');
INSERT INTO `sys_job_log` VALUES (821, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:48');
INSERT INTO `sys_job_log` VALUES (822, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:49');
INSERT INTO `sys_job_log` VALUES (823, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:50');
INSERT INTO `sys_job_log` VALUES (824, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:51');
INSERT INTO `sys_job_log` VALUES (825, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:52');
INSERT INTO `sys_job_log` VALUES (826, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:53');
INSERT INTO `sys_job_log` VALUES (827, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:54');
INSERT INTO `sys_job_log` VALUES (828, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:23:55');
INSERT INTO `sys_job_log` VALUES (829, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:56');
INSERT INTO `sys_job_log` VALUES (830, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:57');
INSERT INTO `sys_job_log` VALUES (831, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:58');
INSERT INTO `sys_job_log` VALUES (832, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:23:59');
INSERT INTO `sys_job_log` VALUES (833, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:00');
INSERT INTO `sys_job_log` VALUES (834, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:01');
INSERT INTO `sys_job_log` VALUES (835, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:02');
INSERT INTO `sys_job_log` VALUES (836, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:03');
INSERT INTO `sys_job_log` VALUES (837, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:04');
INSERT INTO `sys_job_log` VALUES (838, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:05');
INSERT INTO `sys_job_log` VALUES (839, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:06');
INSERT INTO `sys_job_log` VALUES (840, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:07');
INSERT INTO `sys_job_log` VALUES (841, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:08');
INSERT INTO `sys_job_log` VALUES (842, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:09');
INSERT INTO `sys_job_log` VALUES (843, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:10');
INSERT INTO `sys_job_log` VALUES (844, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:11');
INSERT INTO `sys_job_log` VALUES (845, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:12');
INSERT INTO `sys_job_log` VALUES (846, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:13');
INSERT INTO `sys_job_log` VALUES (847, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:14');
INSERT INTO `sys_job_log` VALUES (848, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:15');
INSERT INTO `sys_job_log` VALUES (849, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:16');
INSERT INTO `sys_job_log` VALUES (850, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:17');
INSERT INTO `sys_job_log` VALUES (851, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:18');
INSERT INTO `sys_job_log` VALUES (852, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:19');
INSERT INTO `sys_job_log` VALUES (853, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:20');
INSERT INTO `sys_job_log` VALUES (854, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:21');
INSERT INTO `sys_job_log` VALUES (855, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:22');
INSERT INTO `sys_job_log` VALUES (856, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:23');
INSERT INTO `sys_job_log` VALUES (857, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:24');
INSERT INTO `sys_job_log` VALUES (858, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:25');
INSERT INTO `sys_job_log` VALUES (859, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:26');
INSERT INTO `sys_job_log` VALUES (860, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:27');
INSERT INTO `sys_job_log` VALUES (861, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:28');
INSERT INTO `sys_job_log` VALUES (862, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:29');
INSERT INTO `sys_job_log` VALUES (863, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:30');
INSERT INTO `sys_job_log` VALUES (864, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:31');
INSERT INTO `sys_job_log` VALUES (865, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:32');
INSERT INTO `sys_job_log` VALUES (866, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:33');
INSERT INTO `sys_job_log` VALUES (867, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:34');
INSERT INTO `sys_job_log` VALUES (868, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:35');
INSERT INTO `sys_job_log` VALUES (869, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:36');
INSERT INTO `sys_job_log` VALUES (870, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:37');
INSERT INTO `sys_job_log` VALUES (871, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:38');
INSERT INTO `sys_job_log` VALUES (872, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:39');
INSERT INTO `sys_job_log` VALUES (873, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:40');
INSERT INTO `sys_job_log` VALUES (874, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:41');
INSERT INTO `sys_job_log` VALUES (875, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:42');
INSERT INTO `sys_job_log` VALUES (876, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:43');
INSERT INTO `sys_job_log` VALUES (877, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:44');
INSERT INTO `sys_job_log` VALUES (878, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:45');
INSERT INTO `sys_job_log` VALUES (879, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:46');
INSERT INTO `sys_job_log` VALUES (880, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:47');
INSERT INTO `sys_job_log` VALUES (881, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:48');
INSERT INTO `sys_job_log` VALUES (882, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:49');
INSERT INTO `sys_job_log` VALUES (883, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:50');
INSERT INTO `sys_job_log` VALUES (884, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:51');
INSERT INTO `sys_job_log` VALUES (885, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:52');
INSERT INTO `sys_job_log` VALUES (886, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:53');
INSERT INTO `sys_job_log` VALUES (887, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:54');
INSERT INTO `sys_job_log` VALUES (888, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:55');
INSERT INTO `sys_job_log` VALUES (889, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:24:56');
INSERT INTO `sys_job_log` VALUES (890, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:57');
INSERT INTO `sys_job_log` VALUES (891, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:58');
INSERT INTO `sys_job_log` VALUES (892, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:24:59');
INSERT INTO `sys_job_log` VALUES (893, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:00');
INSERT INTO `sys_job_log` VALUES (894, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:01');
INSERT INTO `sys_job_log` VALUES (895, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:02');
INSERT INTO `sys_job_log` VALUES (896, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:03');
INSERT INTO `sys_job_log` VALUES (897, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:04');
INSERT INTO `sys_job_log` VALUES (898, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:05');
INSERT INTO `sys_job_log` VALUES (899, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:06');
INSERT INTO `sys_job_log` VALUES (900, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:07');
INSERT INTO `sys_job_log` VALUES (901, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:08');
INSERT INTO `sys_job_log` VALUES (902, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:09');
INSERT INTO `sys_job_log` VALUES (903, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:10');
INSERT INTO `sys_job_log` VALUES (904, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:11');
INSERT INTO `sys_job_log` VALUES (905, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:12');
INSERT INTO `sys_job_log` VALUES (906, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:13');
INSERT INTO `sys_job_log` VALUES (907, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 18:25:14');
INSERT INTO `sys_job_log` VALUES (908, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:15');
INSERT INTO `sys_job_log` VALUES (909, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:16');
INSERT INTO `sys_job_log` VALUES (910, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:17');
INSERT INTO `sys_job_log` VALUES (911, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:18');
INSERT INTO `sys_job_log` VALUES (912, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：2毫秒', '0', '', '2023-03-17 18:25:19');
INSERT INTO `sys_job_log` VALUES (913, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:20');
INSERT INTO `sys_job_log` VALUES (914, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:21');
INSERT INTO `sys_job_log` VALUES (915, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:22');
INSERT INTO `sys_job_log` VALUES (916, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:23');
INSERT INTO `sys_job_log` VALUES (917, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:24');
INSERT INTO `sys_job_log` VALUES (918, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:25');
INSERT INTO `sys_job_log` VALUES (919, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:26');
INSERT INTO `sys_job_log` VALUES (920, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:27');
INSERT INTO `sys_job_log` VALUES (921, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:28');
INSERT INTO `sys_job_log` VALUES (922, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:29');
INSERT INTO `sys_job_log` VALUES (923, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:30');
INSERT INTO `sys_job_log` VALUES (924, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:31');
INSERT INTO `sys_job_log` VALUES (925, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:32');
INSERT INTO `sys_job_log` VALUES (926, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:33');
INSERT INTO `sys_job_log` VALUES (927, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:34');
INSERT INTO `sys_job_log` VALUES (928, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:35');
INSERT INTO `sys_job_log` VALUES (929, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:36');
INSERT INTO `sys_job_log` VALUES (930, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:37');
INSERT INTO `sys_job_log` VALUES (931, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:38');
INSERT INTO `sys_job_log` VALUES (932, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:39');
INSERT INTO `sys_job_log` VALUES (933, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:40');
INSERT INTO `sys_job_log` VALUES (934, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:41');
INSERT INTO `sys_job_log` VALUES (935, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:42');
INSERT INTO `sys_job_log` VALUES (936, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:43');
INSERT INTO `sys_job_log` VALUES (937, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:44');
INSERT INTO `sys_job_log` VALUES (938, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:45');
INSERT INTO `sys_job_log` VALUES (939, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:46');
INSERT INTO `sys_job_log` VALUES (940, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:47');
INSERT INTO `sys_job_log` VALUES (941, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:48');
INSERT INTO `sys_job_log` VALUES (942, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:49');
INSERT INTO `sys_job_log` VALUES (943, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:50');
INSERT INTO `sys_job_log` VALUES (944, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:51');
INSERT INTO `sys_job_log` VALUES (945, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:25:52');
INSERT INTO `sys_job_log` VALUES (946, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:53');
INSERT INTO `sys_job_log` VALUES (947, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:54');
INSERT INTO `sys_job_log` VALUES (948, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：3毫秒', '0', '', '2023-03-17 18:25:55');
INSERT INTO `sys_job_log` VALUES (949, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:56');
INSERT INTO `sys_job_log` VALUES (950, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:57');
INSERT INTO `sys_job_log` VALUES (951, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:58');
INSERT INTO `sys_job_log` VALUES (952, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:25:59');
INSERT INTO `sys_job_log` VALUES (953, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:00');
INSERT INTO `sys_job_log` VALUES (954, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:01');
INSERT INTO `sys_job_log` VALUES (955, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:02');
INSERT INTO `sys_job_log` VALUES (956, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:03');
INSERT INTO `sys_job_log` VALUES (957, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:04');
INSERT INTO `sys_job_log` VALUES (958, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:05');
INSERT INTO `sys_job_log` VALUES (959, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:06');
INSERT INTO `sys_job_log` VALUES (960, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:07');
INSERT INTO `sys_job_log` VALUES (961, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:08');
INSERT INTO `sys_job_log` VALUES (962, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:09');
INSERT INTO `sys_job_log` VALUES (963, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:10');
INSERT INTO `sys_job_log` VALUES (964, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:11');
INSERT INTO `sys_job_log` VALUES (965, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:12');
INSERT INTO `sys_job_log` VALUES (966, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:13');
INSERT INTO `sys_job_log` VALUES (967, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:14');
INSERT INTO `sys_job_log` VALUES (968, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:15');
INSERT INTO `sys_job_log` VALUES (969, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:16');
INSERT INTO `sys_job_log` VALUES (970, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:17');
INSERT INTO `sys_job_log` VALUES (971, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:18');
INSERT INTO `sys_job_log` VALUES (972, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:19');
INSERT INTO `sys_job_log` VALUES (973, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:20');
INSERT INTO `sys_job_log` VALUES (974, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:21');
INSERT INTO `sys_job_log` VALUES (975, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：1毫秒', '0', '', '2023-03-17 18:26:22');
INSERT INTO `sys_job_log` VALUES (976, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:23');
INSERT INTO `sys_job_log` VALUES (977, '系统默认（无参）', 'DEFAULT', 'hhTask.ryNoParams', '系统默认（无参） 总共耗时：0毫秒', '0', '', '2023-03-17 18:26:24');

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
                                   `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
                                   `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
                                   `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
                                   `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
                                   `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
                                   `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
                                   `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
                                   `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
                                   `login_time` datetime(0) NULL DEFAULT NULL COMMENT '访问时间',
                                   PRIMARY KEY (`info_id`) USING BTREE,
                                   INDEX `idx_sys_logininfor_s`(`status`) USING BTREE,
                                   INDEX `idx_sys_logininfor_lt`(`login_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 135 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-16 13:19:04');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '1', '验证码错误', '2023-03-17 07:18:43');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-17 07:18:48');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-17 18:12:28');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-17 18:37:50');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-23 14:29:11');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-23 15:00:57');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-23 17:23:52');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-23 23:26:16');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 01:24:28');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 09:29:25');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 13:07:10');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 13:51:26');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:55:16');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 14:56:13');
INSERT INTO `sys_logininfor` VALUES (115, 'staff', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:56:22');
INSERT INTO `sys_logininfor` VALUES (116, 'staff', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 14:57:59');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:58:04');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 14:59:09');
INSERT INTO `sys_logininfor` VALUES (119, 'cplh_admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '1', '登录用户：cplh_admin 不存在', '2023-03-24 14:59:15');
INSERT INTO `sys_logininfor` VALUES (120, 'cplh_admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '1', '验证码错误', '2023-03-24 14:59:21');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:59:27');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 14:59:33');
INSERT INTO `sys_logininfor` VALUES (123, 'staff', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:59:43');
INSERT INTO `sys_logininfor` VALUES (124, 'staff', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 14:59:54');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 14:59:59');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 16:30:30');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 17:39:38');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-24 18:07:17');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-24 18:18:07');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-25 00:17:00');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '退出成功', '2023-03-25 00:33:57');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-25 00:34:01');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-25 23:25:20');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 10', 'Windows 10', '0', '登录成功', '2023-03-26 00:04:39');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
                             `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
                             `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
                             `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
                             `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
                             `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
                             `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
                             `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
                             `is_frame` int(1) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
                             `is_cache` int(1) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
                             `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
                             `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
                             `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
                             `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
                             `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
                             `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
                             PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1086 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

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

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
                               `notice_id` int(4) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
                               `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
                               `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
                               `notice_content` longblob NULL COMMENT '公告内容',
                               `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
                               `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                               `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                               `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                               `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                               `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2023-03-16 13:18:55', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2023-03-16 13:18:55', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
                                 `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
                                 `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
                                 `business_type` int(2) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
                                 `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
                                 `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
                                 `operator_type` int(1) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
                                 `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
                                 `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
                                 `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
                                 `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
                                 `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
                                 `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
                                 `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
                                 `status` int(1) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
                                 `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
                                 `oper_time` datetime(0) NULL DEFAULT NULL COMMENT '操作时间',
                                 `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
                                 PRIMARY KEY (`oper_id`) USING BTREE,
                                 INDEX `idx_sys_oper_log_bt`(`business_type`) USING BTREE,
                                 INDEX `idx_sys_oper_log_s`(`status`) USING BTREE,
                                 INDEX `idx_sys_oper_log_ot`(`oper_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 63 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;


-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
                             `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
                             `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
                             `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
                             `post_sort` int(4) NOT NULL COMMENT '显示顺序',
                             `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
                             `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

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
                             `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
                             `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
                             `role_sort` int(4) NOT NULL COMMENT '显示顺序',
                             `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
                             `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
                             `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
                             `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
                             `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2023-03-16 13:18:52', '', NULL, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
                                  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
                                  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
                                  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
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

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
                             `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
                             `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
                             `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
                             `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
                             `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
                             `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
                             `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
                             `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
                             `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
                             `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
                             `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
                             `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                             `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
                             `login_date` datetime(0) NULL DEFAULT NULL COMMENT '最后登录时间',
                             `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                             `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                             `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                             `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                             `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '超级管理员', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2023-03-26 00:04:39', 'admin', '2023-03-16 13:18:52', '', '2023-03-26 00:04:38', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'staff', '员工', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2023-03-24 14:59:43', 'admin', '2023-03-16 13:18:52', 'admin', '2023-03-24 15:00:08', '测试员');
INSERT INTO `sys_user` VALUES (3, 100, 'sss', 'sss', '00', '', '', '0', '', '$2a$10$CxVZh5odoL9EoknGczQapeD10dS9UBh/vpOOuZXRT9HVZ/1utwyDG', '0', '2', '', NULL, 'admin', '2023-03-23 15:19:22', '', NULL, '1312');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
                                  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
                                  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
                                  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

-- ----------------------------
-- Table structure for test_common
-- ----------------------------
DROP TABLE IF EXISTS `test_common`;
CREATE TABLE `test_common`  (
                                `id` bigint(20) NOT NULL COMMENT '主键id',
                                `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
                                `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                                `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
                                `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                                `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
                                `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
                                `level` bigint(20) NULL DEFAULT NULL COMMENT '级别（取数据字典）',
                                `send_doc_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发文字号',
                                `send_doc_unit` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发文单位',
                                `publish_time` date NULL DEFAULT NULL COMMENT '发布时间',
                                `deadline` datetime(0) NULL DEFAULT NULL COMMENT '截至日期',
                                `label` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '标签',
                                `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '文章内容',
                                `money` decimal(18, 2) NULL DEFAULT NULL COMMENT '金额',
                                `views` bigint(20) NULL DEFAULT NULL COMMENT '阅读次数',
                                `newfileId` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '附件',
                                `imageId` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '常规表演示' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_common
-- ----------------------------

-- ----------------------------
-- Table structure for test_tree
-- ----------------------------
DROP TABLE IF EXISTS `test_tree`;
CREATE TABLE `test_tree`  (
                              `id` bigint(20) NOT NULL COMMENT '主键',
                              `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父id',
                              `tree_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '值',
                              `version` int(11) NULL DEFAULT 0 COMMENT '版本',
                              `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
                              `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
                              `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
                              `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新人',
                              `del_flag` int(11) NULL DEFAULT 0 COMMENT '删除标志',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '测试树表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_tree
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
