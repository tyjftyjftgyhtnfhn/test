package com.hh.flow.utils;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.CommonAssert;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowInfo;
import com.hh.flow.domain.FlowLine;
import com.hh.flow.domain.FlowPoint;
import com.hh.flow.vo.FlowCombine;
import org.apache.commons.lang3.StringUtils;
import org.dom4j.Document;
import org.dom4j.Element;
import org.dom4j.io.SAXReader;

import java.io.IOException;
import java.io.InputStream;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * 流程配置帮助类
 *
 * @author zhoukai
 */
public class WorkflowConfigUtil {
    /**
     * 无参构造
     */
    public WorkflowConfigUtil() {

    }


    /**
     * 读取配置
     *
     * @param is
     * @throws Exception
     */
    public static FlowCombine registerConfig(InputStream is) throws Exception {
        if (null == is) {
            throw new ServiceException("文件不存在！");
        }

        // 读取流程点配置
        SAXReader reader = new SAXReader();
        Document doc = reader.read(is);
        FlowCombine combine = readDocument(doc);
        try {
            if (is != null) {
                is.close();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return combine;
    }

    @SuppressWarnings("unchecked")
    private static FlowCombine readDocument(Document doc) throws Exception {
        // 获取流程节点
        Element rootElement = doc.getRootElement();

        List<Element> flowElements = rootElement.elements();
        FlowCombine combine = new FlowCombine();
        //所有的流程
        List<FlowInfo> allFlow = combine.getAllFlow();
        //所有的流程结点
        List<FlowPoint> allPoint = combine.getAllPoint();
        //所有的流程连线
        List<FlowLine> allLine = combine.getAllLine();
        //新增的时候同一个流程只能有一个，即使是version不同,很重要！！
        Set<String> flowCodeSet = new HashSet<>();
        for (Element e : flowElements) {
            FlowInfo model = new FlowInfo();
            allFlow.add(model);
            String key = e.getName();
            String version = e.attributeValue("version");
            String flowCode = e.attributeValue("flowCode");
            CommonAssert.notBlank(flowCode, "【" + key + "】流程flowCode为空!");
            CommonAssert.notBlank(version, "【" + key + "】流程version为空!");
            Long id = IdUtils.snowflakeId();
            //发布
            model.setIsPublish(1);
            model.setFlowName(key);
            model.setFlowCode(flowCode);
            //初始未删除
            model.setIsDelete(0);
            model.setVersion(version);
            model.setUpdateTime(new Date());
            model.setId(id);
            CommonAssert.isFalse(flowCodeSet.contains(flowCode), "[" + flowCode + "]" + FlowConstant.SAME_FLOW_CODE);
            flowCodeSet.add(flowCode);
            List<Element> lstElement = e.elements();
            //每一个流程的开始结点个数
            int startNum = 0;
            Set<String> pointCodeSet = new HashSet<String>();
            //便利一个流程中的各个节点
            for (Element el : lstElement)
            {
                FlowPoint flowPoint = initPointAndCondition(el, id, version);
                if (FlowConstant.START_POINT_CODE.equals(flowPoint.getPointCode())) {
                    startNum++;
                    CommonAssert.isFalse(startNum > 1, "[" + el.getName() + "]" + FlowConstant.MUL_START_POINT);
                }
                //保证不存在重复的PointCode
                CommonAssert.isFalse(pointCodeSet.contains(flowPoint.getPointCode()), "【" + e.getName() + "】" + FlowConstant.SAME_POINT_CODE);
                pointCodeSet.add(flowPoint.getPointCode());
                allPoint.add(flowPoint);
                allLine.addAll(flowPoint.getLineList());
            }
            CommonAssert.isFalse(startNum == 0, "[" + key + "]" + FlowConstant.LOST_STAET_POINT);
            //校验所有目标节点是否都存在
            validaIsExistDestPoint(allLine, pointCodeSet);
        }
        return combine;
    }

    /**
     * 校验所有的目标节点是否存在
     *
     * @param allLine
     * @param pointCodeSet
     */
    private static void validaIsExistDestPoint(List<FlowLine> allLine, Set<String> pointCodeSet) {
        for (int i = 0; i < allLine.size(); i++) {
            String nextPointCode = allLine.get(i).getNextPointCode();
            CommonAssert.isFalse(!pointCodeSet.contains(nextPointCode), "【" + nextPointCode + "】" + FlowConstant.NULL_POINT_CODE);
        }
    }


    /**
     * 读取工作节点和跳转条件
     *
     * @param e
     * @param infoId
     * @param version
     * @return
     */
    private static FlowPoint initPointAndCondition(Element e, Long infoId, String version) {
        List<Element> conditionElement = e.elements();
        FlowPoint point = new FlowPoint();
        List<FlowLine> lineList = point.getLineList();
        point.setId(IdUtils.snowflakeId());
        point.setPointName(e.getName());
        //默认中间节点
        point.setPointType(1);
        String pointCode = e.attributeValue("pointCode");
        //开始结点
        if ("start".equals(e.getName())) {
            point.setPointType(0);
            CommonAssert.isFalse(StringUtils.isNotBlank(pointCode), "开始结点<start>的pointCode不生效,不要设置pointCode!");
            CommonAssert.isFalse(conditionElement.size() == 0 || conditionElement == null, "开始结点必须有<jump>子节点");
            //开始结点的pointCode默认为start
            pointCode = FlowConstant.START_POINT_CODE;
        } else {//过程结点
            point.setPointType(1);
        }
        point.setVersion(version);
        point.setPointCode(pointCode);
        CommonAssert.notBlank(pointCode, "[" + e.getName() + "]" + FlowConstant.LOST_POINT_CODE);

        point.setInfoId(infoId);
        point.setUpdateTime(new Date());

        //跳转条件的集合
        Set<String> conditionSet = new HashSet<>();
        //目标结点的集合 这两个集合都不能重复
        Set<String> targetSet = new HashSet<>();
        //遍历节点下的跳转条件
        for (int i = 0; i < conditionElement.size(); i++) {
            Element condition = conditionElement.get(i);
            FlowLine flowLine = new FlowLine();
            if ("jump".equals(condition.getName())) {
                flowLine.setId(IdUtils.snowflakeId());
                //流程id
                flowLine.setInfoId(infoId);
                //节点id
                flowLine.setPointId(point.getId());
                //起始节点
                flowLine.setNowPointCode(pointCode);
                //目标节点
                String target = condition.getText();
                CommonAssert.notBlank(target, "【" + e.getName() + "】" + FlowConstant.LOST_DEST_POINT);
                CommonAssert.isFalse(targetSet.contains(target), "[" + e.getName() + "]" + FlowConstant.SAME_DEST_POINT);
                targetSet.add(target);
                flowLine.setNextPointCode(target);
                String userCode = condition.attributeValue("userCode");
                String value = condition.attributeValue("conditionValue");
                CommonAssert.isFalse("start".equals(e.getName()) && (StringUtils.isNotBlank(userCode) || StringUtils.isNotBlank(value)), FlowConstant.MEANINGLESS_CONDITION);
                //角色约束
                flowLine.setUserCode(userCode);
                //条件约束
                flowLine.setConditionValue(value);
                CommonAssert.isFalse(conditionSet.contains(value), "[" + e.getName() + "]" + FlowConstant.SAME_CONDITION_VALUE);
                conditionSet.add(value);
                lineList.add(flowLine);
            } else {
                throw new ServiceException("非法节点:<" + condition.getName() + ">!");
            }
        }

        return point;
    }

}
