<template>
  <div :style="'height:' + height">
    <iframe
      :src="url"
      style="width: 100%; height: 100%"
    />
  </div>
</template>
<script>
export default {
  name: "WarmFlow",
  data() {
    return {
      height: document.documentElement.clientHeight - 94.5 + "px;",
      url: ""
    };
  },
  mounted() {
    this.url = `/warm-flow-ui/warm-flow/${this.$route.params.id}?disabled=${this.$route.query.disabled}&pageNum=${this.$route.query.pageNum}`;
    // this.url = `http://localhost:81/warm-flow-ui/warm-flow/${this.$route.params.id}?disabled=${this.$route.query.disabled}&pageNum=${this.$route.query.pageNum}`;

    this.iframeLoaded();
  },
  methods: {
    iframeLoaded() {
      window.onmessage = (event) => {
        console.log(event);
        switch (event.data.method) {
          case "close":
            this.close();
            break;
        }
      }
    },
    close() {
      const obj = { path: "/flow/definition", query: { t: Date.now(), pageNum: this.$route.query.pageNum } };
      this.$tab.closeOpenPage(obj);
    }
  }
};
</script>
