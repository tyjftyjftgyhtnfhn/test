<template>
  <div :style="'height:' + height" :class="{ 'dark-mode': isDark }">
    <el-header :style="headerStyle">
      <div style="padding: 10px 0px; text-align: right;">
        <div>
          <el-tooltip effect="dark" content="暗模式" placement="bottom">
            <el-button size="small" :type="isDark ? 'primary' : ''" @click="handleTheme('theme-dark')">暗模式</el-button>
          </el-tooltip>
          <el-tooltip effect="dark" content="明模式" placement="bottom">
            <el-button size="small" :type="!isDark ? 'primary' : ''" @click="handleTheme('theme-light')">明模式</el-button>
          </el-tooltip>
        </div>
      </div>
    </el-header>
    <iframe id="warmChart" :src="url" style="width: 100%; height: 100%"/>
  </div>
</template>
<script>
import {getToken} from "@/utils/auth";

export default {
  name: "WarmFlow",
  data() {
    return {
      height: document.documentElement.clientHeight - 94.5 + "px;",
      url: "",
      isDark: false
    };
  },
  computed: {
    headerStyle() {
      return {
        borderBottom: this.isDark ? '1px solid #404040' : '1px solid rgb(218 218 218)',
        borderLeft: this.isDark ? '1px solid #404040' : '1px solid rgb(218 218 218)',
        borderRight: this.isDark ? '1px solid #404040' : '1px solid rgb(218 218 218)',
        borderTop: this.isDark ? '1px solid #404040' : 'none',
        height: 'auto',
        backgroundColor: this.isDark ? '#2d2d2d' : '',
        color: this.isDark ? '#e2e8f0' : ''
      };
    }
  },
  mounted() {
    // 流程定义id
    const id = this.$route.params.id
    // 是否只显示设计器, true:只显示设计器 false:显示基础信息和设计器
    const onlyDesignShow = this.$route.query.onlyDesignShow
    // 是否可编辑 , true:不可编辑  false:可编辑
    const disabled = this.$route.query.disabled
    // 检测当前页面是否处于暗黑模式，通过 URL 参数或 DOM 判断
    const urlTheme = this.$route.query.theme;
    if (urlTheme === 'dark') {
      this.isDark = true;
    } else if (document.documentElement.classList.contains('dark') || document.body.classList.contains('dark')) {
      this.isDark = true;
    }
    const themeParam = this.isDark ? '&theme=dark' : '';
    const baseUrl = `${process.env.VUE_APP_FLOW_API}/warm-flow-ui/index.html?id=${id}&onlyDesignShow=${onlyDesignShow}&disabled=${disabled}${themeParam}`;
    this.url = baseUrl + `&Authorization=Bearer ` + getToken();
    window.addEventListener("message", this.handleMessage);
  },
  beforeDestroy() {
    window.removeEventListener("message", this.handleMessage);
  },
  methods: {
    handleMessage(event) {
      console.log(event.data.method, event);
      switch (event.data.method) {
        case "close":
          this.close();
          break;
      }
    },
    close() {
      // 路由参数传递时间戳 来触发页面刷新
      const obj = { path: "/flow/definition", query: { t: Date.now(), pageNum: this.$route.query.pageNum } };
      this.$tab.closeOpenPage(obj);
    },
    handleTheme(theme) {
      // 获取目标窗口对象
      const targetWindow = document.getElementById('warmChart').contentWindow;
      targetWindow.postMessage({type: theme}, "*");
      this.isDark = theme === 'theme-dark';
    },
  }
};
</script>

<style scoped>
.dark-mode {
  background-color: #1a1a1a;
}

.dark-mode .el-header {
  background-color: #2d2d2d;
  border-bottom-color: #404040 !important;
  color: #e2e8f0;
}
</style>
