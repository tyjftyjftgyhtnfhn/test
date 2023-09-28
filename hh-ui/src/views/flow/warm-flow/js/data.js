// 测试数据
const graphData = {
  nodes: [
    {
      id: "node_id_1",
      type: "start",
      x: 200,
      y: 200,
      text: { x: 200, y: 200, value: "开始" },
      properties: {
        status: "approval"
      },
    },
    {
      id: "node_id_2",
      type: "between",
      x: 400,
      y: 200,
      text: { x: 400, y: 200, value: "待提交" },
      properties: {
        status: "pass"
      },
    },
    {
      id: "node_id_3",
      type: "between",
      x: 600,
      y: 200,
      text: { x: 600, y: 200, value: "组长审批" },
      properties: {
        status: "approval"
      },
    },
    {
      id: "node_id_4",
      type: "between",
      x: 800,
      y: 200,
      text: { x: 800, y: 200, value: "部门审批" },
      properties: {
        status: "approval"
      },
    },
    {
      id: "node_id_5",
      type: "between",
      x: 1000,
      y: 200,
      text: { x: 1000, y: 200, value: "hr审批" },
      properties: {
        status: "approval"
      },
    },
    {
      id: "node_id_6",
      type: "end",
      x: 1200,
      y: 200,
      text: { x: 1200, y: 200, value: "结束" },
      properties: {},
    },
  ],
  edges: [
    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_1",
      targetNodeId: "node_id_2",
      text: { x: 270, y: 200, value: "通过" },
      startPoint: { x: 220, y: 200 },
      endPoint: { x: 340, y: 200 },
      properties: {},
    },
    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_2",
      targetNodeId: "node_id_3",
      text: { x: 500, y: 200, value: "通过" },
      startPoint: { x: 460, y: 200 },
      endPoint: { x: 540, y: 200 },
      properties: {},
    },
    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_3",
      targetNodeId: "node_id_4",
      text: { x: 700, y: 200, value: "通过" },
      startPoint: { x: 660, y: 200 },
      endPoint: { x: 740, y: 200 },
      properties: {},
    },
    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_4",
      targetNodeId: "node_id_5",
      text: { x: 900, y: 200, value: "通过1" },
      startPoint: { x: 860, y: 200 },
      endPoint: { x: 940, y: 200 },
      properties: {},
    },
    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_5",
      targetNodeId: "node_id_6",
      text: { x: 1120, y: 200, value: "通过" },
      startPoint: { x: 1060, y: 200 },
      endPoint: { x: 1180, y: 200 },
      properties: {},
    },

    {
      id: "edge_id",
      type: "skip",
      sourceNodeId: "node_id_4",
      targetNodeId: "node_id_2",
      text: { x: 600, y: 100, value: "驳回" },
      startPoint: { x: 800, y: 160 },
      endPoint: { x: 400, y: 160 },
      pointsList: [
        { x: 800, y: 160 },
        { x: 800, y: 100 },
        { x: 400, y: 100 },
        { x: 400, y: 160 },
      ],
      properties: {},
    },
  ],
};

export default graphData
