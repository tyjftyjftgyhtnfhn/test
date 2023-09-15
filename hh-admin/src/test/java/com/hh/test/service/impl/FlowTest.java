package com.hh.test.service.impl;


import com.hh.test.enums.FlowType;
import com.warm.flow.core.domain.dto.FlowParams;
import com.warm.flow.core.domain.entity.FlowDefinition;
import com.warm.flow.core.domain.entity.FlowInstance;
import com.warm.flow.core.enums.SkipType;
import com.warm.flow.core.mapper.FlowInstanceMapper;
import com.warm.flow.core.service.DefService;
import com.warm.flow.core.service.InsService;
import com.warm.flow.core.utils.FlowConfigUtil;
import com.warm.tools.utils.IdUtils;
import org.dom4j.Document;
import org.dom4j.io.OutputFormat;
import org.dom4j.io.XMLWriter;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.Arrays;


@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
public class FlowTest {

    @Resource
    private DefService defService;

    @Resource
    private InsService insService;

    
    public FlowParams getUser() {
        FlowParams flowParams = FlowParams.build().flowCode("leaveFlow")
                .createBy("zhangshan")
                .nickName("张三")
                .permissionFlag(Arrays.asList("xianren"))
                .ext(FlowType.TEST_LEAVE_SERIAL1.name());
        return flowParams;
    }

    @Test
    public void deployFlow() throws Exception {
        defService.importXml(new FileInputStream("D:/IdeaProjects/min/hh-vue/hh-admin/src/main/resources/serial1.xml"));
    }

    @Test
    public void creatFlowConfig() throws Exception {
        FlowDefinition definition = FlowConfigUtil.readDocument(new FileInputStream("D:/IdeaProjects/min/hh-vue/hh-admin/src/main/resources/serial1.xml"));
        Document document = FlowConfigUtil.createDocument(definition);
        // 设置生成xml的格式
        OutputFormat of = OutputFormat.createPrettyPrint();
        // 设置编码格式
        of.setEncoding("UTF-8");

        // 生成xml文件
        File file = new File("D:/IdeaProjects/min/hh-vue/hh-admin/src/main/resources/serial1_new.xml");
        if (file.exists()){
            file.delete();
        }
        //创建一个xml文档编辑器
        XMLWriter writer = new XMLWriter(new FileOutputStream(file), of);
        //把刚刚创建的document放到文档编辑器中
        writer.write(document);
        writer.close();
    }


    @Test
    public void startFlow() {
        insService.start("1", getUser());
    }

    @Test
    public void skipFlow() throws Exception {
        // flowManagerService.skipFlow(1642241652926058496L, "驳回", getUser());
        // flowManagerService.skipFlow(1642241652926058496L, null, getUser());
        insService.skip(1646900555861331968L, getUser());
        insService.skip(1646900555861331968L, getUser().skipType(SkipType.PASS.getKey()));
        // flowManagerService.skipFlow(1643081321913913344L, "审批通过", getUser());
        // flowManagerService.skipFlow(1643081321913913344L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
    }

    @Resource
    private FlowInstanceMapper instanceMapper;

    @Test
    public void instanceExt(){
        FlowInstance flowInstance = new FlowInstance();
        flowInstance.setId(IdUtils.nextId());
    }

}
