import { RectNode, RectNodeModel } from "@logicflow/core";

class BetweenModel extends RectNodeModel {

  initNodeData(data) {
    super.initNodeData(data);
    this.width = 100;
    this.height = 80;
    this.radius = 5;
  }
  getNodeStyle() {
    const style = super.getNodeStyle();
    // if (this.properties.status === "pass") {
    //   style.stroke = "green";
    // } else if (this.properties.status === "reject") {
    //   style.stroke = "#ffba00";
    // } else if (this.properties.status === "approval") {
    //   style.stroke = "red";
    // } else {
    //   style.stroke = "#909399";
    // }
    return style
  }
}

class BetweenView extends RectNode {}

export default {
  type: "between",
  model: BetweenModel,
  view: BetweenView,
};
