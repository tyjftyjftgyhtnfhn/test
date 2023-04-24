<template>
  <div class="app-container">
    <!-- 添加或修改流程实例对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="1000px" v-if="open" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="150px"  :disabled="disabled">
        <el-form-item label="审批意见" prop="nodeCode">
          <el-input v-model="form.message" type="textarea" placeholder="请输入审批意见"
                    :autosize="{minRows: 4, maxRows: 4}"/>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" v-if="!disabled" @click="pass">审核通过</el-button>
        <el-button @click="noPass" v-if="!disabled">不通过</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getInstance, addInstance, updateInstance } from "@/api/flow/instance";

export default {
  name: "Dialog",
  data() {
    return {
      // 是否禁用表单
      disabled: false,
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        message: [
          { required: true, message: "审批意见不能为空", trigger: "blur" }
        ],
      }
    };
  },
  methods: {
    /** 打开流程实例弹框 */
    async show(id, disabled) {
      this.reset();
      this.disabled = disabled
      if (id) {
        await getInstance(id).then(response => {
          this.form = response.data;
        });
      }
      this.open = true
      if (this.disabled) {
        this.title = "详情"
      } else if (id) {
        this.title = "修改"
      } else {
        this.title = "新增"
      }
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        businessId: null,
        nodeCode: null,
        nodeName: null,
        flowStatus: null,
        flowVersion: null,
        userCode: null,
        userName: null,
        definitionId: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null
      };
      this.resetForm("form");
    },
    /** 审核通过按钮 */
    pass() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateInstance(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.$emit('refresh');
            });
          } else {
            addInstance(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.$emit('refresh');
            });
          }
        }
      });
    },
    noPass() {
      alert("1")
    },
  }
};
</script>
