/**
 * 节点样式处理方法
 * @param _this
 * @param style
 * @returns {*}
 */
export const nodeStyleHandle = (_this, style) => {
  if (_this.properties.status === "pass") {
    style.stroke = "green";
  } else if (_this.properties.status === "reject") {
    style.stroke = "#ffba00";
  } else if (_this.properties.status === "approval") {
    style.stroke = "red";
  } else {
    style.stroke = "#909399";
  }
  return style
}

/**
 * 节点大小处理方法
 * @param _this
 * @param style
 * @returns {*}
 */
export const nodeSizeHandle = (_this) => {
  _this.width = 120;
  _this.height = 80;
  _this.radius = 5;
}
