package com.hh.flow.utils;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.CommonAssert;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.domain.FlowSkip;
import com.hh.flow.domain.FlowNode;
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
public class FlowConfigUtil {
    /**
     * 无参构造
     */
    private FlowConfigUtil() {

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
        // 获取流程结点
        Element rootElement = doc.getRootElement();

        List<Element> flowElements = rootElement.elements();
        FlowCombine combine = new FlowCombine();
        //所有的流程
        List<FlowDefinition> flowDefinitions = combine.getAllDefinitions();
        //所有的流程结点
        List<FlowNode> allNodes = combine.getAllNodes();
        //所有的流程连线
        List<FlowSkip> allSkips = combine.getAllSkips();
        //新增的时候同一个流程只能有一个，即使是version不同,很重要！！
        Set<String> flowCodeSet = new HashSet<>();
        for (Element e : flowElements) {
            FlowDefinition model = new FlowDefinition();
            flowDefinitions.add(model);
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
            model.setVersion(version);
            model.setUpdateTime(new Date());
            model.setId(id);
            CommonAssert.isFalse(flowCodeSet.contains(flowCode), "[" + flowCode + "]" + FlowConstant.SAME_FLOW_CODE);
            flowCodeSet.add(flowCode);
            List<Element> lstElement = e.elements();
            //每一个流程的开始结点个数
            int startNum = 0;
            Set<String> nodeCodeSet = new HashSet<String>();
            //便利一个流程中的各个结点
            for (Element el : lstElement)
            {
                FlowNode flowNode = initNodeAndCondition(el, id, version);
                if (FlowConstant.START_NODE_CODE.equals(flowNode.getNodeCode())) {
                    startNum++;
                    CommonAssert.isFalse(startNum > 1, "[" + el.getName() + "]" + FlowConstant.MUL_START_NODE);
                }
                //保证不存在重复的PointCode
                CommonAssert.isFalse(nodeCodeSet.contains(flowNode.getNodeCode()), "【" + e.getName() + "】" + FlowConstant.SAME_NODE_CODE);
                nodeCodeSet.add(flowNode.getNodeCode());
                allNodes.add(flowNode);
                allSkips.addAll(flowNode.getLineList());
            }
            CommonAssert.isFalse(startNum == 0, "[" + key + "]" + FlowConstant.LOST_START_NODE);
            //校验所有目标结点是否都存在
            validaIsExistDestPoint(allSkips, nodeCodeSet);
        }
        return combine;
    }

    /**
     * 校验所有的目标结点是否存在
     *
     * @param allSkips
     * @param nodeCodeSet
     */
    private static void validaIsExistDestPoint(List<FlowSkip> allSkips, Set<String> nodeCodeSet) {
        for (int i = 0; i < allSkips.size(); i++) {
            String nextNodeCode = allSkips.get(i).getNextNodeCode();
            CommonAssert.isFalse(!nodeCodeSet.contains(nextNodeCode), "【" + nextNodeCode + "】" + FlowConstant.NULL_NODE_CODE);
        }
    }


    /**
     * 读取工作结点和跳转条件
     *
     * @param e
     * @param definitionId
     * @param version
     * @return
     */
    private static FlowNode initNodeAndCondition(Element e, Long definitionId, String version) {
        List<Element> conditionElement = e.elements();
        FlowNode nodes = new FlowNode();
        List<FlowSkip> skips = nodes.getLineList();
        nodes.setId(IdUtils.snowflakeId());
        nodes.setNodeName(e.getName());
        //默认中间结点
        nodes.setNodeType(1);
        String nodeCode = e.attributeValue("nodeCode");
        //开始结点
        if ("start".equals(e.getName())) {
            nodes.setNodeType(0);
            CommonAssert.isFalse(StringUtils.isNotBlank(nodeCode), "开始结点<start>的nodeCode不生效,不要设置nodeCode!");
            CommonAssert.isFalse(conditionElement.size() == 0 || conditionElement == null, "开始结点必须有<jump>子结点");
            //开始结点的pointCode默认为start
            nodeCode = FlowConstant.START_NODE_CODE;
        } else {//过程结点
            nodes.setNodeType(1);
        }
        nodes.setVersion(version);
        nodes.setNodeCode(nodeCode);
        CommonAssert.notBlank(nodeCode, "[" + e.getName() + "]" + FlowConstant.LOST_NODE_CODE);

        nodes.setDefinitionId(definitionId);
        nodes.setUpdateTime(new Date());

        //跳转条件的集合
        Set<String> conditionSet = new HashSet<>();
        //目标结点的集合 这两个集合都不能重复
        Set<String> targetSet = new HashSet<>();
        //遍历结点下的跳转条件
        for (int i = 0; i < conditionElement.size(); i++) {
            Element condition = conditionElement.get(i);
            FlowSkip skip = new FlowSkip();
            if ("jump".equals(condition.getName())) {
                skip.setId(IdUtils.snowflakeId());
                //流程id
                skip.setDefinitionId(definitionId);
                //结点id
                skip.setNodeId(nodes.getId());
                //起始结点
                skip.setNowNodeCode(nodeCode);
                //目标结点
                String target = condition.getText();
                CommonAssert.notBlank(target, "【" + e.getName() + "】" + FlowConstant.LOST_DEST_NODE);
                CommonAssert.isFalse(targetSet.contains(target), "[" + e.getName() + "]" + FlowConstant.SAME_DEST_NODE);
                targetSet.add(target);
                skip.setNextNodeCode(target);
                String roleCode = condition.attributeValue("roleCode");
                String value = condition.attributeValue("conditionValue");
                CommonAssert.isFalse("start".equals(e.getName()) && (StringUtils.isNotBlank(roleCode) || StringUtils.isNotBlank(value)), FlowConstant.MEANINGLESS_CONDITION);
                //角色约束
                skip.setRoleCode(roleCode);
                //条件约束
                skip.setConditionValue(value);
                CommonAssert.isFalse(conditionSet.contains(value), "[" + e.getName() + "]" + FlowConstant.SAME_CONDITION_VALUE);
                conditionSet.add(value);
                skips.add(skip);
            } else {
                throw new ServiceException("非法结点:<" + condition.getName() + ">!");
            }
        }

        return nodes;
    }

}
