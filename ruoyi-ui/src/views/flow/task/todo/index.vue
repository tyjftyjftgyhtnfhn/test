<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="mini" :inline="true" v-show="showSearch" label-width="100px">
      <el-form-item label="任务名称" prop="nodeName">
        <el-input
          v-model="queryParams.nodeName"
          placeholder="请输入任务名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="流程状态" prop="flowStatus">
        <el-select v-model="queryParams.flowStatus" placeholder="请选择流程状态" clearable>
          <el-option
            v-for="dict in dict.type.flow_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间" prop="createTime">
        <el-date-picker
          clearable size="small"
          v-model="queryParams.createTime"
          type="datetime"
          value-format="yyyy-MM-dd HH:mm:ss"
          placeholder="选择创建时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>
    <el-table v-loading="loading" :data="instanceList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" fixed />
      <el-table-column label="序号" width="55" align="center" key="id" prop="id">
        <template slot-scope="scope">
          {{ scope.$index + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="id" width="100" align="center" prop="id" :show-overflow-tooltip="true"/>
      <el-table-column label="流程名称" align="center" prop="flowName" :show-overflow-tooltip="true"/>
      <el-table-column label="任务名称" align="center" prop="nodeName" :show-overflow-tooltip="true"/>
      <el-table-column label="审批人" align="center" prop="approver" :show-overflow-tooltip="true"/>
      <el-table-column label="转办人" align="center" prop="transferredBy" :show-overflow-tooltip="true"/>
      <el-table-column label="委派人" align="center" prop="delegate" :show-overflow-tooltip="true"/>
      <el-table-column label="流程状态" align="center" prop="flowStatus" :show-overflow-tooltip="true">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.flow_status" :value="scope.row.flowStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" width="160" :show-overflow-tooltip="true">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="150" fixed="right" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            @click="handle(scope.row)"
            v-hasPermi="['flow:execute:handle']"
          >办理</el-button>
          <el-button
            size="mini"
            type="text"
            @click="transferShow(scope.row)"
            v-hasPermi="['flow:execute:handle']"
          >转办</el-button>
          <el-button
            size="mini"
            type="text"
            @click="toFlowImage(scope.row.instanceId)"
          >流程图</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改OA 请假申请对话框 -->
    <el-dialog title="转办" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="权限标识" prop="permissionFlag">
          <el-select v-model="form.permissionFlag" multiple collapse-tags filterable>
            <el-option-group
              v-for="groupOption in groupOptions"
              :key="groupOption.label"
              :label="groupOption.label">
              <el-option
                v-for="item in groupOption.options"
                :key="item.value"
                :label="item.label"
                :value="item.value">
              </el-option>
            </el-option-group>
          </el-select>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="transfer">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <component v-bind:is="approve" v-model="businessId" :taskId="taskId" @refresh="getList"></component>
    <el-dialog title="流程图" :visible.sync="flowChart" width="80%">
      <img :src="imgUrl" width="100%" style="margin:0 auto"/>
    </el-dialog>
  </div>
</template>

<script>
import {getTaskById, toDoPage, transfer} from "@/api/flow/execute";
import { flowImage } from "@/api/flow/definition";
import {listRole} from "@/api/system/role";
import {listUser} from "@/api/system/user";
import {listDept} from "@/api/system/dept";

export default {
  name: "Todo",
  dicts: ['flow_status'],
  data() {
    return {
      // 遮罩层
      loading: true,
      imgUrl: "",
      flowChart: false,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 流程实例表格数据
      instanceList: [],
      // 业务审批页面
      approve: null,
      taskId: "",
      businessId: "",
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        nodeName: null,
        flowStatus: null,
        approver: null,
        createTime: null,
      },
      // 是否显示弹出层
      open: false,
      groupOptions: [],
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        permissionFlag: [
          { required: true, message: "请选择权限标识", trigger: "change" }
        ],
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询流程实例列表 */
    getList() {
      this.loading = true;
      toDoPage(this.queryParams).then(response => {
        this.instanceList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 办理按钮操作 */
    handle(row) {
      this.taskId = row.id
      this.businessId = row.businessId
      if (row.fromCustom == 'N' && row.fromPath) {
        // 实际情况是，不同条件对应不同的页面，所以用动态组件
        this.approve = (resolve) => require([`@/views/${row.fromPath}`], resolve)
      }
    },
    toFlowImage(instanceId) {
      flowImage(instanceId).then(response => {
        this.flowChart = true
        this.imgUrl = "data:image/gif;base64," + response.data;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        permissionFlag: null,
      };
      this.resetForm("form");
    },
    /** 转办弹框显示按钮操作 */
    transferShow(row) {
      this.reset();
      this.taskId =row.id
      getTaskById(this.taskId).then(res => {
        this.form.permissionFlag = res.data.permissionFlag.split(",")
      });
      this.getPermissionFlag();
      this.open = true;
    },

    /** 转办按钮操作 */
    transfer() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          transfer(this.taskId, Array.isArray(this.form.permissionFlag)
            ? this.form.permissionFlag.join(',') : this.form.permissionFlag).then(() => {
            this.$modal.msgSuccess("转办成功");
            this.open = false;
          })
        }
      });
    },

    /** 选择角色权限范围触发 */
    getPermissionFlag() {
      listRole().then(response => {
        let groupOption = {
          label: '角色',
          options: response.rows.map(item =>{
              return {
                value: 'role:' + item.roleId,
                label: item.roleName
              }
            }
          )
        }
        this.groupOptions.push(groupOption);
        listUser().then(response => {
          let groupOption = {
            label: '用户',
            options: response.rows.map(item =>{
                return {
                  value: 'user:'+ item.userId,
                  label: item.nickName
                }
              }
            )
          }
          this.groupOptions.push(groupOption);
          listDept().then(response => {
            let groupOption = {
              label: '部门',
              options: response.data.map(item =>{
                  return {
                    value: 'dept:' + item.deptId,
                    label: item.deptName
                  }
                }
              )
            }
            this.groupOptions.push(groupOption);
          });
        });
      });
    },
  }
};
</script>
