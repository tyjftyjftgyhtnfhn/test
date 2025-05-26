<template>
  <el-dialog title="流程图" :visible.sync="dialogVisible"  width="80%" @close="handleClose">
    <div :style="'height:' + height">
      <iframe :src="url"  style="width: 100%; height: 100%"/>
    </div>
  </el-dialog>
</template>
<script>
import {getToken} from "@/utils/auth";

export default {
  name: "WarmChart",
  props: {
    // 组件调用时传入的流程实例ID
    insId: { type: [String, Number], default: null },
    flowChart: { type: Boolean, default: false },
  },
  data() {
    return {
      height: document.documentElement.clientHeight - 94.5 + "px",
      url: "",
      dialogVisible: this.flowChart // 使用本地数据来管理状态
    };
  },
  watch: {
    // 监听 prop 变化来更新本地状态
    flowChart(newVal) {
      this.dialogVisible = newVal;
    }
  },

  methods: {
    handleClose() {
      // 关闭时通知父组件
      this.$emit('update:flowChart', false);
    }
  },

  created() {
    this.url = `${process.env.VUE_APP_FLOW_API}/warm-flow-ui/index.html?id=${this.insId}&type=FlowChart&_t=${Date.now()}&Authorization=Bearer ` + getToken();
  },

};
</script>
