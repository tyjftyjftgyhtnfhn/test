<template>
<div class="app-container">
  <el-form ref="form" :model="form" :rules="rules" label-width="110px">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddFlowNode">添加</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteFlowNode">删除</el-button>
      </el-col>
    </el-row>
    <el-table :data="nodeList" :row-class-name="rowFlowNodeIndex"
              :row-style="{ height:'0px' }"
              :cell-style="{ padding:'2px' }"
              :header-cell-style="{ background: '#eef1f6', color: '#606266' }"
              stripe max-height="560"
              @selection-change="handleFlowNodeSelectionChange" ref="flowNode">
      <el-table-column type="selection" width="50" align="center" />
      <el-table-column label="序号" align="center" prop="index" width="50"/>
      <el-table-column label="结点类型" prop="nodeType" width="150">
        <template slot-scope="scope">
          <el-select v-model="scope.row.nodeType" placeholder="请选择结点类型">
            <el-option
              v-for="dict in dict.type.node_type"
              :key="parseInt(dict.value)"
              :label="dict.label"
              :value="parseInt(dict.value)"
            ></el-option>
          </el-select>
        </template>
      </el-table-column>
      <el-table-column label="流程结点名称" prop="nodeName" width="200">
        <template slot-scope="scope">
          <el-input v-model="scope.row.nodeName" placeholder="请输入流程结点名称"/>
        </template>
      </el-table-column>
      <el-table-column label="流程结点编码" prop="nodeCode" width="100">
        <template slot-scope="scope">
          <el-input v-model="scope.row.nodeCode" placeholder="请输入流程结点编码"/>
        </template>
      </el-table-column>
      <el-table-column label="角色编码" prop="roleCode" width="200">
        <template slot-scope="scope">
          <el-select v-model="scope.row.roleCode" placeholder="请选择角色编码">

          </el-select>
        </template>
      </el-table-column>
      <el-table-column label="跳转规则" prop="skipRules" :show-overflow-tooltip="true" >
        <template slot-scope="scope">
          <el-input v-model="scope.row.skipRules" :disabled="true" />
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="200" fixed="right" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            v-hasPermi="['flow:definition:skip']"
          >跳转规则配置</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-form>
  <div slot="footer" class="dialog-footer" style="text-align: center;margin-left:-100px;margin-top:10px;">
    <el-button type="primary" @click="submitForm">提交</el-button>
  </div>
</div>
</template>

<script>

import {getNodeList, saveNode} from "@/api/flow/definition";

export default {
  name: "Design",
  dicts: ['node_type'],
  data() {
    return {
      // 子表选中数据
      checkedFlowNode: [],
      // 流程结点表格数据
      nodeList: [],
      definitionId: null,
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        // flowCode: [
        //   { required: true, message: "流程编码不能为空", trigger: "blur" }
        // ],
        // version: [
        //   { required: true, message: "流程版本不能为空", trigger: "blur" }
        // ],
        // isPublish: [
        //   { required: true, message: "是否发布不能为空", trigger: "change" }
        // ],
      }
    };
  },
  created() {
    this.definitionId = this.$route.params && this.$route.params.id;
    if (this.definitionId) {
      // 获取表详细信息
      getNodeList(this.definitionId).then(res => {
        this.nodeList = res.data;
      });
    }
  },
  methods: {
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.nodeList = this.nodeList;
          saveNode(this.form.nodeList, this.definitionId).then(response => {
            this.$modal.msgSuccess("保存成功");
          });
        }
      });
    },
    /** 流程结点序号 */
    rowFlowNodeIndex({ row, rowIndex }) {
      row.index = rowIndex + 1;
    },
    /** 流程结点添加按钮操作 */
    handleAddFlowNode() {
      let obj = {};
      obj.nodeType = "";
      obj.nodeName = "";
      obj.nodeCode = "";
      this.nodeList.push(obj);
    },
    /** 流程结点删除按钮操作 */
    handleDeleteFlowNode() {
      if (this.checkedFlowNode.length == 0) {
        this.$modal.msgError("请先选择要删除的流程结点数据");
      } else {
        const nodeList = this.nodeList;
        const checkedFlowNode = this.checkedFlowNode;
        this.nodeList = nodeList.filter(function(item) {
          return checkedFlowNode.indexOf(item.index) == -1
        });
      }
    },
    /** 复选框选中数据 */
    handleFlowNodeSelectionChange(selection) {
      this.checkedFlowNode = selection.map(item => item.index)
    },
  },
}
</script>

<style scoped>

</style>
