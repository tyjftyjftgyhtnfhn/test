package com.hh.flow.constant;

/**
 * @author minliuhua
 * @description: 工作流中用到的一些常量
 * @date: 2023/3/30 14:05
 */
public class FlowConstant {
    /**
     * 流程开始节点编码: start
     **/
    public static final String START_POINT_CODE = "start";

    /**
     * 流程开始节点名称: 开始
     **/
    public static final String START_POINT_NAME = "开始";


    //******************************以下为异常常量****************************************

    public static final String FLOW_CREATE_ERROR = ",流程创建失败!";

    public static final String SAME_CONDITION_VALUE = "同一条件无法指向多个节点" + FLOW_CREATE_ERROR;

    public static final String SAME_DEST_POINT = "同一起点下多个跳转指向同一个目标节点" + FLOW_CREATE_ERROR;

    public static final String SAME_FLOW_CODE = "相同流程编码的流程不能同时创建多个," + FLOW_CREATE_ERROR;

    public static final String MUL_START_POINT = "开始节点超过1个" + FLOW_CREATE_ERROR;

    public static final String ALREADY_EXIST = "流程已经存在,请通过创建新版本的流程对该流程进行更新!";

    public static final String LOST_STAET_POINT = "流程缺少开始节点" + FLOW_CREATE_ERROR;

    public static final String LOST_POINT_CODE = "流程编码缺失" + FLOW_CREATE_ERROR;

    public static final String SAME_POINT_CODE = "同一流程中节点编码重复" + FLOW_CREATE_ERROR;

    public static final String MUL_DEST_POINT = "当前节点可到达节点多余1个,无法获知应该跳转到哪个节点!";

    public static final String MUL_FROM_STATUS = "存在流程状态不同的流程,无法批量处理!";

    public static final String NULL_DEST_POINT = "无可达结点,请检查跳转条件和当前角色是否匹配!";

    public static final String MEANINGLESS_CONDITION = "开始节点的jump的跳转条件和角色控制不需要设置!";

    public static final String MUL_MAIN_ID = "当前业务id已经创建过流程" + FLOW_CREATE_ERROR;

    public static final String LOST_DEST_POINT = "目标结点为空" + FLOW_CREATE_ERROR;

    public static final String NULL_POINT_CODE = "目标结点不存在" + FLOW_CREATE_ERROR;

    public static final String NULL_MAIN_ID = "业务id为空" + FLOW_CREATE_ERROR;

    public static final String NOT_FOUNT_FLOW = "流程获取失败!";

    public static final String NOT_FOUNT_RECORD = "流程记录缺失!";

}
