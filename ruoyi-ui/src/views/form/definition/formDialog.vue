<template>
  <div class="app-container">
    <!-- 添加或修改OA 自定义流程表单对话框 -->
    <el-dialog :title="formName" :visible.sync="showFormDialog" width="500px" v-if="showFormDialog" append-to-body @close="cancel">
      <el-form ref="form" :model="form" :rules="rules" :disabled="disabled">
        <form-create
          class="formCreate"
          :value.sync="formData"
          v-model="fApi"
          :rule="rule"
          :option="option"
          :disabled="disabled"
        ></form-create>
        <el-divider v-if="showApprovalFields"></el-divider>
        <el-form-item label="审批意见" prop="message" v-if="showApprovalFields">
          <el-input v-model="form.message" type="textarea" placeholder="请输入审批意见" :autosize="{ minRows: 4, maxRows: 4 }" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer" v-if="showApprovalFields">
        <el-button type="primary" @click="handleBtn('PASS')">审批通过</el-button>
        <el-button @click="handleBtn('REJECT')">退回</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import formCreate from "@form-create/element-ui";
import { getDefinition, executeLoad, executeHandle, hisLoad } from "@/api/form/definition";

export default {
  name: "Approve",
  dicts: ['flow_status', 'leave_type'],
  components:{
    formCreate: formCreate.$form()
  },
  props: {
    // 来源：0待办-办理 1已办-流程历史记录 2已发布的表单设计
    type: {
      type: String,
      default: "0"
    },
    /* 业务id */
    value: {
      type: String,
      default: "",
    },
    /* 实例id */
    taskId: {
      type: String,
      default: "",
    },
    /* 是否可以标编辑 */
    disabled: {
      type: Boolean,
      default: false,
    },
    // 是否显示弹出层
    visible: {
      type: Boolean,
      default: true
    },
    // 表单名称
    formName: {
      type: String,
      default: "办理"
    },
    // 表单id，查找表单设计内容
    formId: {
      type: String,
      default: ""
    }
  },
  data() {
    return {
      // 表单参数
      form: {
        message: ""
      },
      // 表单设计内容
      formData: {},
      fApi: null,
      rule: [],
      option: {},
      // 表单校验
      rules: {},
      showFormDialog: true,
      showApprovalFields: true // 控制审批意见和按钮是否显示
    };
  },
  async created() {
    let response = null;
    let formContent = null;
    if (this.type === "0") {
      this.reset();
      response = await executeLoad(this.taskId);
      if (!response.data) this.$modal.alertWarning("待办任务不存在");
      formContent = JSON.parse(response.data.form.formContent);
    } else if (this.type === "1") {
      this.showApprovalFields = false;
      response = await hisLoad(this.taskId);
      if (!response.data) this.$modal.alertWarning("历史记录不存在");
      formContent = JSON.parse(response.data.form.formContent);
    } else {
      this.showApprovalFields = false;
      response = await getDefinition(this.formId);
      formContent = JSON.parse(response.data.formContent);
    }
    // 设计表单反显
    this.rule = formCreate.parseJson(JSON.stringify(formContent.rule));
    this.option = formCreate.parseJson(JSON.stringify(formContent.option));
    this.option.submitBtn = false;
    this.formData = response.data.data; // 表单内容
  },
  methods: {
    // 取消按钮
    cancel() {
      this.showFormDialog = false;
      this.reset();
      this.$emit("update:visible", false);
    },
    // 表单重置
    reset() {
      this.formData = {};
      this.form.message = "";
    },
    /** 审核通过按钮 */
    handleBtn(skipType) {
      this.fApi.submit((formData, fApi) => {
        this.$refs["form"].validate(valid => {
          if (valid) {
            executeHandle(this.formData, this.taskId, skipType, this.form.message).then(response => {
              this.$modal.msgSuccess("办理成功");
              this.cancel();
              this.$emit('refresh');
            });
          }
        });
      });
    }
  }
};
</script>
