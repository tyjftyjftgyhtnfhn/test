package com.hh.flow.facade;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.CommonAssert;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.*;
import com.hh.flow.enums.FlowCodeEnum;
import com.hh.flow.service.*;
import com.hh.flow.utils.WorkflowConfigUtil;
import com.hh.flow.vo.FlowCombine;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.domain.SysRole;
import com.hh.system.api.domain.SysUser;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.InputStream;
import java.util.*;
import java.util.stream.Collectors;

/**
 * @author minliuhua
 * @description: 对外发布工作流的实现类
 * @date: 2023/3/30 15:24
 */
@Service
public class WorkflowManagerServiceImpl implements WorkflowManagerService {

    @Resource
    private IFlowRecordService flowRecordService;

    @Resource
    private IFlowPointService flowPointService;

    @Resource
    private IFlowLineService flowLineService;

    @Resource
    private IFlowFlowableService flowableService;

    @Resource
    private IFlowInfoService workflowInfoService;

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public void registerFlowConfig(InputStream is) throws Exception {
        FlowCombine combine = WorkflowConfigUtil.registerConfig(is);
        // 所有的流程
        List<FlowInfo> allFlow = combine.getAllFlow();
        // 所有的流程结点
        List<FlowPoint> allPoint = combine.getAllPoint();
        // 所有的流程连线
        List<FlowLine> allLine = combine.getAllLine();
        // 根据不同策略进行新增或者更新
        updateFlowstrategy(allFlow, allPoint, allLine);
    }

    /**
     * 每次只做新增操作,保证新增的flowCode+version是唯一的
     *
     * @param allFlow
     * @param allPoint
     * @param allLine
     */
    private void updateFlowstrategy(List<FlowInfo> allFlow, List<FlowPoint> allPoint, List<FlowLine> allLine) {
        List<String> flowCodeList = allFlow.stream().map(t -> t.getFlowCode()).collect(Collectors.toList());
        List<FlowInfo> workFlowInfo = workflowInfoService.queryByCodeList(flowCodeList);
        for (int i = 0; i < allFlow.size(); i++) {
            FlowInfo newInfo = allFlow.get(i);
            for (int j = 0; j < workFlowInfo.size(); j++) {
                FlowInfo beforeInfo = workFlowInfo.get(j);
                if (newInfo.getFlowCode().equals(beforeInfo.getFlowCode()) && newInfo.getVersion().equals(beforeInfo.getVersion())) {
                    throw new ServiceException(newInfo.getFlowCode() + "(" + newInfo.getVersion() + ")" + FlowConstant.ALREADY_EXIST);
                }
            }
        }
        if (flowCodeList.size() > 0) {
            workflowInfoService.closeFlowByCodeList(flowCodeList);// 把之前的流程全部关闭,为开启新的流程做准备
            workflowInfoService.batchInsert(allFlow);
            flowPointService.batchInsert(allPoint);
            flowLineService.batchInsert(allLine);
        }
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowFlowable startNewWorkflow(FlowCodeEnum testflow, String businessId) {

        CommonAssert.notNull(testflow, "流程名称不能为空!");
        CommonAssert.notBlank(businessId, "业务id不能为空!");
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowPoint> flowPointList = flowPointService.queryNewVersionFlowPointByFlowCode(testflow.getValue());
        FlowPoint startPoint = getFirstPoint(flowPointList);// 获取开始结点
        return startAWorkFlow(startPoint, Arrays.asList(businessId)).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowFlowable> startNewWorkflow(FlowCodeEnum testflow, List<String> businessIds) {
        CommonAssert.notNull(testflow, "流程名称不能为空!");
        CommonAssert.isFalse(businessIds == null || businessIds.size() == 0, "业务id不能为空!");
        // 根据流程编码获取开启的唯一流程的流程结点集合
        List<FlowPoint> flowPointList = flowPointService.queryNewVersionFlowPointByFlowCode(testflow.getValue());
        FlowPoint startPoint = getFirstPoint(flowPointList);// 获取开始结点
        return startAWorkFlow(startPoint, businessIds);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowFlowable startNewWorkflow(FlowCodeEnum testflow, String businessId, String version) {
        CommonAssert.notNull(testflow, "流程名称不能为空!");
        CommonAssert.notBlank(businessId, "业务id不能为空!");
        CommonAssert.notBlank(version, "流程版本不能为空!");// 既然调了该方法，我们就认定你是需要传版本号的，所以不能为空
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowPoint> flowPointList = flowPointService.queryFlowPointByFlowCodeAndVersion(testflow.getValue(), version);
        FlowPoint startPoint = getFirstPoint(flowPointList);// 获取开始结点
        return startAWorkFlow(startPoint, Arrays.asList(businessId)).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowFlowable> startNewWorkflow(FlowCodeEnum testflow, List<String> businessIds, String version) {
        CommonAssert.notNull(testflow, "流程名称不能为空!");
        CommonAssert.isFalse(businessIds == null || businessIds.size() == 0, "业务id不能为空!");
        CommonAssert.notBlank(version, "流程版本不能为空!");// 既然调了该方法，我们就认定你是需要传版本号的，所以不能为空
        // 根据流程编码+版本号确定唯一的流程结点集合
        List<FlowPoint> flowPointList = flowPointService.queryFlowPointByFlowCodeAndVersion(testflow.getValue(), version);
        FlowPoint startPoint = getFirstPoint(flowPointList);// 获取开始结点
        return startAWorkFlow(startPoint, businessIds);
    }

    /**
     * 根据开始的结点,业务id集合开启流程
     *
     * @param startPoint
     * @param ids
     * @return
     */
    private List<FlowFlowable> startAWorkFlow(FlowPoint startPoint, List<String> ids) {
        List<FlowFlowable> flowList = new ArrayList<FlowFlowable>();
        List<FlowRecord> recordList = new ArrayList<FlowRecord>();
        // 查询下一个流程的集合
        FlowPoint firstTruePoint = getNextPoint(startPoint.getInfoId(), "start" , null);
        for (int i = 0; i < ids.size(); i++) {
            String businessId = ids.get(i);
            CommonAssert.notBlank(businessId, FlowConstant.NULL_MAIN_ID);
            // TODO min 后面关联用户
            SysUser user = SecurityUtils.getLoginUser().getUser();
            FlowFlowable flow = new FlowFlowable();
            Date now = new Date();
            Long id = IdUtils.snowflakeId();
            flow.setId(id);
            flow.setInfoId(firstTruePoint.getInfoId());// 记录流程id
            flow.setBusinessId(businessId);
            // 关联业务id,起始后面可以不用到业务id,传业务id目前来看只是为了批量创建流程的时候能创建出有区别化的流程,也是为了后期需要用到businessId。
            flow.setFlowCode(firstTruePoint.getPointCode());
            flow.setFlowName(firstTruePoint.getPointName());
            flow.setFlowVersion(startPoint.getVersion());
            flow.setCreateTime(now);
            flow.setUpdateTime(now);
            flow.setUserCode(user.getUserName());
            flow.setUserName(user.getNickName());

            FlowRecord record = new FlowRecord();
            record.setId(IdUtils.snowflakeId());
            record.setFlowFrom(startPoint.getPointCode());
            record.setFlowFromName(startPoint.getPointName());
            record.setFlowTo(firstTruePoint.getPointCode());
            record.setFlowToName(firstTruePoint.getPointName());
            record.setConditionValue("开启流程");
            record.setCreateTime(new Date());
            // TODO min 后面关联用户
            record.setUserCode(user.getUserName());
            record.setUserName(user.getNickName());// 谁开启的流程
            record.setFlowableId(id);// 关联流程
            flowList.add(flow);
            recordList.add(record);
        }
        flowableService.batchInsert(flowList);
        flowRecordService.batchInsert(recordList);
        return flowList;
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowFlowable jumpFlow(Long infoId, String conditionValue) throws Exception {
        return jumpFlow(Arrays.asList(infoId), conditionValue, null).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowFlowable> jumpFlow(List<Long> infoIds, String conditionValue) throws Exception {
        return jumpFlow(infoIds, conditionValue, null);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public FlowFlowable jumpFlow(Long infoId, String conditionValue, String message) throws Exception {
        return jumpFlow(Arrays.asList(infoId), conditionValue, message).get(0);
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public List<FlowFlowable> jumpFlow(List<Long> infoIds, String conditionValue, String message) throws Exception {
        CommonAssert.isFalse(message != null && message.length() > 500, "意见长度过长!");
        List<FlowFlowable> flowList = flowableService.queryByidWithUpdateLock(infoIds);// 获取当前流程
        CommonAssert.isFalse(flowList == null || flowList.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        CommonAssert.isFalse(flowList.size() < infoIds.size(), FlowConstant.NOT_FOUNT_FLOW);
        valiSameFromStatu(flowList);// 校验这些流程的流程状态是否相同，只有相同的情况下，下面才好做统一处理
        FlowPoint nextPoint = getNextPoint(flowList.get(0).getInfoId(), flowList.get(0).getFlowCode(), conditionValue);// 获取去关联的结点
        List<FlowRecord> recordList = new ArrayList<FlowRecord>();

        for (int i = 0; i < flowList.size(); i++) {
            FlowFlowable flow = flowList.get(i);
            FlowRecord record = new FlowRecord();
            record.setId(IdUtils.snowflakeId());
            record.setCreateTime(new Date());
            record.setFlowableId(flow.getId());
            record.setFlowFrom(flow.getFlowCode());
            record.setFlowFromName(flow.getFlowName());
            record.setFlowTo(nextPoint.getPointCode());
            record.setFlowToName(nextPoint.getPointName());
            record.setConditionValue(conditionValue);
            record.setMessage(message);
            recordList.add(record);
            // TODO min 后面关联用户
            SysUser user = SecurityUtils.getLoginUser().getUser();
            record.setUserCode(user.getUserName());
            record.setUserName(user.getNickName());
            flow.setUpdateTime(new Date());
            flow.setFlowCode(nextPoint.getPointCode());// 记录新的流程状态编码
            flow.setFlowName(nextPoint.getPointName());// 记录新的流程状态名称

        }

        flowRecordService.batchInsert(recordList);
        flowableService.batchUpdate(flowList);
        return flowList;
    }

    /**
     * 批量流程校验,如批量处理一批流程,其中有些流程在a状态，有些在b状态，这样就会抛MUL_FROM_STATUS异常。
     * 这种情况调整为根据流程状态进行分批批量跳转就可以了
     *
     * @param flowList
     */
    private void valiSameFromStatu(List<FlowFlowable> flowList) {
        Map<String, List<FlowFlowable>> groupMap = flowList.stream().collect(Collectors.groupingBy(t -> t.getInfoId() + "_" + t.getFlowCode()));
        if (groupMap.size() > 1) {
            throw new ServiceException(FlowConstant.MUL_FROM_STATUS);
        }
        // for(Map.Entry<String, List<FlowFlowable>> entry:groupMap.entrySet()){
        // List<FlowFlowable> ableList = entry.getValue();
        // if(ableList.size()>1){
        // }
        // }
    }

    /**
     * 权限和条件校验
     *
     * @param flowLine
     * @param conditionValue
     * @return
     */
    private FlowLine valiAuthAndCondition(List<FlowLine> flowLine, String conditionValue) {
        if (flowLine == null || flowLine.size() == 0) {
            return null;
        }
        if (conditionValue == null) {
            flowLine = flowLine.stream().filter(t -> StringUtils.isBlank(t.getConditionValue())).collect(Collectors.toList());
        } else {
            flowLine = flowLine.stream().filter(t -> conditionValue.equals(t.getConditionValue())).collect(Collectors.toList());
        }

        // TODO min 后面关联用户
        List<SysRole> roleList = SecurityUtils.getLoginUser().getUser().getRoles();
        CommonAssert.isFalse(roleList == null || roleList.size() == 0, "当前账号无角色权限!");
        for (int i = flowLine.size() - 1; i >= 0; i--)
        {
        	int j = 0;
        	for (; j < roleList.size(); j++)
        	{
        		if (StringUtils.isBlank(flowLine.get(i).getUserCode()))
        		{
        			break;// 无需做角色过滤
        		}
        		else if (flowLine.get(i).getUserCode().equals(roleList.get(j).getRoleKey()))
        		{
        			break;
        		}
        	}
        	if (j == roleList.size())
        	{// 未匹配到角色
        		flowLine.remove(i);
        	}
        }
        CommonAssert.isFalse(flowLine.size() > 1, FlowConstant.MUL_DEST_POINT);
        CommonAssert.isFalse(flowLine.size() == 0, FlowConstant.NULL_DEST_POINT);
        if (flowLine.size() == 0) {
            return null;
        } else {
            return flowLine.get(0);// 第一个结点
        }
    }

    /**
     * 根据流程id+当前流程结点编码获取与之直接关联(其为源结点)的结点。 infoId:流程id pointCode:当前流程状态
     * conditionValue:跳转条件,没有填写的话不做校验
     *
     * @param infoId
     * @param pointCode
     * @param conditionValue
     * @return
     */
    private FlowPoint getNextPoint(Long infoId, String pointCode, String conditionValue) {
        CommonAssert.notNull(infoId, "流程id不能为空!");
        CommonAssert.notBlank(pointCode, "当前流程编码不能为空!");
        FlowLine lineCondition = new FlowLine();
        lineCondition.setInfoId(infoId);
        List<FlowLine> flowLineList = flowLineService.selectList(lineCondition);
        Map<String, ArrayList<FlowLine>> lineMap = new HashMap<String, ArrayList<FlowLine>>();// key是当前节点编码,value是其关联的线
        for (int i = 0; i < flowLineList.size(); i++) {
            FlowLine line = flowLineList.get(i);
            String nowPointCode = line.getNowPointCode();
            ArrayList<FlowLine> relaList = lineMap.get(nowPointCode);
            if (relaList == null) {
                relaList = new ArrayList<FlowLine>();
                relaList.add(line);
                lineMap.put(nowPointCode, relaList);
            } else {
                relaList.add(line);
            }
        }
        List<FlowLine> flowLine = lineMap.get(pointCode);
        FlowLine nextLine = valiAuthAndCondition(flowLine, conditionValue);
        CommonAssert.isFalse(nextLine == null, FlowConstant.NULL_DEST_POINT);
        FlowPoint query = new FlowPoint();
        query.setInfoId(infoId);
        query.setPointCode(nextLine.getNextPointCode());
        List<FlowPoint> pointList = flowPointService.selectList(query);
        CommonAssert.isFalse(pointList.size() == 0, "流程节点数据缺失!");
        CommonAssert.isFalse(pointList.size() > 1, "[" + nextLine.getNextPointCode() + "]存在同名节点!");
        return pointList.get(0);

    }

    /**
     * 有且只能有一个开始结点
     *
     * @param flowPointList
     * @return
     */
    private FlowPoint getFirstPoint(List<FlowPoint> flowPointList) {
        for (int i = 0; i < flowPointList.size(); i++) {
            if (0 == flowPointList.get(i).getPointType()) {
                return flowPointList.get(i);
            }
        }
        throw new ServiceException("该流程没有开始结点,请检查该流程的结构!");
    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public void rollBack(List<Long> infoIds) {
        List<FlowFlowable> ableList =
                flowableService.queryByidWithUpdateLock(infoIds);
        CommonAssert.isFalse(infoIds.size() > ableList.size(),
                FlowConstant.NOT_FOUNT_FLOW);
        List<FlowRecord> recordList = flowRecordService.queryByFlowableId(infoIds);
        Map<Long, FlowRecord> recordMap = new HashMap<>();
        for (int i = 0; i < recordList.size(); i++) {//找到每个流程最近的一次记录
            FlowRecord record = recordList.get(i);
            Long infoId = record.getFlowableId();
            FlowRecord before = recordMap.get(infoId);
            if (before != null && before.getCreateTime().before(record.getCreateTime())) {
                recordMap.put(infoId, record);
            } else if (before == null) {
                recordMap.put(infoId, record);
            }
        }

        for (int i = 0; i < ableList.size(); i++) {
            FlowFlowable able = ableList.get(i);
            FlowRecord record = recordMap.get(able.getId());
            CommonAssert.isFalse(record == null, FlowConstant.NOT_FOUNT_RECORD);
            able.setFlowCode(record.getFlowFrom());
            able.setFlowName(record.getFlowFromName());//变回之前的状态
        }
        List<FlowRecord> newestRecordList = new
                ArrayList<FlowRecord>(recordMap.values());
        List<Long> recordIds =
                newestRecordList.stream().map(t -> t.getId()).collect(Collectors.toList());
        flowableService.batchUpdate(ableList);
        flowRecordService.batchDelete(recordIds);

    }

    @Override
    // @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Transactional
    public void rollBack(Long infoId) {
        rollBack(Arrays.asList(infoId));
    }

}
