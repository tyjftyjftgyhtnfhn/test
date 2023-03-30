package com.hh.flow.facade;


import com.hh.flow.domain.FlowFlowable;
import com.hh.flow.enums.FlowCodeEnum;

import java.io.InputStream;
import java.util.List;

/**
 * @author minliuhua
 * @description: 工作流对外发布的唯一接口
 * @date: 2023/3/30 15:23
 */
public interface WorkflowManagerService {

    /**
     * 注册流程时使用，请在文档指导下规范使用
     *
     * @param is 配置文件流
     * @return 返回审查的流程初始化数据
     */
    public void registerFlowConfig(InputStream is) throws Exception;

    /**
     * 开启一个新的流程,默认使用testflow的最新发布流程。
     *
     * @param testflow   流程名
     * @param businessId 业务id
     * @return 流程当前状态
     */
    public FlowFlowable startNewWorkflow(FlowCodeEnum testflow, String businessId);

    /**
     * 开启一个新的流程,设置流程版本号。
     *
     * @param testflow   流程名
     * @param businessId 业务id
     * @param version    流程版本
     * @return 流程当前状态
     */
    public FlowFlowable startNewWorkflow(FlowCodeEnum testflow, String businessId, String version);

    /**
     * 开启多个新的流程,默认使用发布的那个流程
     *
     * @param testflow    流程名
     * @param businessIds 业务id集合
     * @return 流程当前状态
     */
    public List<FlowFlowable> startNewWorkflow(FlowCodeEnum testflow, List<String> businessIds);

    /**
     * 开启多个新的流程,设置流程版本号。
     *
     * @param testflow    流程名
     * @param businessIds 业务id集合
     * @param version     流程版本
     * @return 流程当前状态
     */
    public List<FlowFlowable> startNewWorkflow(FlowCodeEnum testflow, List<String> businessIds, String version);


    /**
     * 流程流转,根据conditionValue跳转到指定结点
     *
     * @param infoId         流程id
     * @param conditionValue 跳转条件
     * @return 流程流转后状态
     */
    public FlowFlowable jumpFlow(Long infoId, String conditionValue) throws Exception;

    /**
     * 流程流转,根据conditionValue跳转到指定结点 【附带跳转信息】
     *
     * @param infoId         流程id
     * @param conditionValue 跳转条件
     * @return 流程流转后状态
     */
    public FlowFlowable jumpFlow(Long infoId, String conditionValue, String message) throws Exception;


    /**
     * 批量流程跳转
     * 暂时只支持多条相同状态的流程做相同的跳转
     * 要不全部成功,要不全部失败,不存在某部分成功，部分不成功！
     *
     * @return 流程流转后状态
     */
    public List<FlowFlowable> jumpFlow(List<Long> infoIds, String conditionValue) throws Exception;

    /**
     * 批量流程跳转 【附带跳转信息】
     * 暂时只支持多条相同状态的流程做相同的跳转
     * 要不全部成功,要不全部失败,不存在某部分成功，部分不成功！
     *
     * @return 流程流转后状态
     */
    public List<FlowFlowable> jumpFlow(List<Long> infoIds, String conditionValue, String message) throws Exception;

     /**
      * 多个流程批量回滚
      * @param infoIds
      */
    public void rollBack(List<Long> infoIds);

     /**
      * 单个流程回滚
      * @param infoId
      */
    public void rollBack(Long infoId);

}
