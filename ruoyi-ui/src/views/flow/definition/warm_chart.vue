<template>
  <div :style="'height:' + height" :class="{ 'dark-mode': isDark }">
    <el-header :style="headerStyle">
      <div style="padding: 10px 0px; text-align: right;">
        <div>
          <el-tooltip effect="dark" content="暗模式" placement="bottom">
            <el-button size="small" icon="Rank" @click="handleTheme('theme-dark')">暗模式</el-button>
          </el-tooltip>
          <el-tooltip effect="dark" content="明模式" placement="bottom">
            <el-button size="small" icon="Rank" @click="handleTheme('theme-light')">明模式</el-button>
          </el-tooltip>
        </div>
      </div>
    </el-header>
    <iframe id="warmChart" :src="url"  style="width: 100%; height: 100%"/>
  </div>
</template>
<script>
import {getToken} from "@/utils/auth";

export default {
  name: "WarmChart",
  props: {
    // 组件调用时传入的流程实例ID
    insId: { type: [String, Number], default: null }
  },
  data() {
    return {
      height: document.documentElement.clientHeight - 200 + "px;",
      url: "",
      isDark: false,
    };
  },
  computed: {
    headerStyle() {
      return {
        borderBottom: this.isDark ? '1px solid #404040' : '1px solid rgb(218 218 218)',
        height: 'auto',
        backgroundColor: this.isDark ? '#2d2d2d' : '',
        color: this.isDark ? '#e2e8f0' : ''
      };
    }
  },

  watch: {
    insId: {
      immediate: true,
      handler(newVal) {
        // 检测当前页面是否处于暗黑模式
        const urlTheme = this.$route.query.theme;
        if (urlTheme === 'dark') {
          this.isDark = true;
        } else if (document.documentElement.classList.contains('dark') || document.body.classList.contains('dark')) {
          this.isDark = true;
        }
        const themeParam = this.isDark ? '&theme=dark' : '';
        const baseUrl = `${process.env.VUE_APP_FLOW_API}/warm-flow-ui/index.html?id=${newVal}&type=FlowChart${themeParam}`;
        this.url = baseUrl + `&Authorization=Bearer ${getToken()}`;
      }
    }
  },

  methods: {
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
