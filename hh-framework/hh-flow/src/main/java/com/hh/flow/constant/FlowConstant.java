package com.hh.flow.constant;

/**
 * @author minliuhua
 * @description: 工作流中用到的一些常量
 * @date: 2023/3/30 14:05
 */
public class FlowConstant {
    /**
     * 流程开始结点编码: start
     **/
    public static final String START_NODE_CODE = "start";

    /**
     * 流程开始结点名称: 开始
     **/
    public static final String START_NODE_NAME = "开始";


    //******************************以下为异常常量****************************************

    public static final String FLOW_CREATE_ERROR = ",流程创建失败!";

    public static final String SAME_CONDITION_VALUE = "同一条件无法指向多个结点" + FLOW_CREATE_ERROR;

    public static final String SAME_DEST_NODE = "同一起点下多个跳转指向同一个目标结点" + FLOW_CREATE_ERROR;

    public static final String SAME_FLOW_CODE = "相同流程的编码的不能重复," + FLOW_CREATE_ERROR;

    public static final String MUL_START_NODE = "开始结点超过1个" + FLOW_CREATE_ERROR;

    public static final String ALREADY_EXIST = "流程已经存在,请通过创建新版本的流程对该流程进行更新!";

    public static final String LOST_START_NODE = "流程缺少开始结点" + FLOW_CREATE_ERROR;

    public static final String LOST_NODE_CODE = "流程编码缺失" + FLOW_CREATE_ERROR;

    public static final String SAME_NODE_CODE = "同一流程中结点编码重复" + FLOW_CREATE_ERROR;

    public static final String MUL_DEST_NODE = "当前结点有多个可跳转的结点,无法获知应该跳转到哪个结点!";

    public static final String MUL_FROM_STATUS = "存在流程状态不同的流程,无法批量处理!";

    public static final String NULL_DEST_NODE = "无法跳转到结点,请检查跳转条件和当前角色是否匹配!";

    public static final String MEANINGLESS_CONDITION = "开始结点的jump的跳转条件和角色控制不需要设置!";

    public static final String MUL_BUSINESS_ID = "当前业务id已经创建过流程" + FLOW_CREATE_ERROR;

    public static final String LOST_DEST_NODE = "目标结点为空" + FLOW_CREATE_ERROR;

    public static final String NULL_NODE_CODE = "目标结点不存在" + FLOW_CREATE_ERROR;

    public static final String NULL_BUSINESS_ID = "业务id为空" + FLOW_CREATE_ERROR;

    public static final String NOT_FOUNT_FLOW = "流程获取失败!";

    public static final String NOT_FOUNT_HIS = "实例历史记录缺失!";

}
