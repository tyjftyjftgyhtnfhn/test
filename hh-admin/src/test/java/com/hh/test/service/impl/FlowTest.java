package com.hh.test.service.impl;


import com.hh.common.utils.http.HttpUtils;
import com.hh.flow.enums.FlowCodeEnum;
import com.hh.flow.facade.FlowManagerService;
import org.junit.jupiter.api.Test;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.io.FileInputStream;


@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
public class FlowTest {

    private static final Logger log = LoggerFactory.getLogger(HttpUtils.class);

    @Resource
    private FlowManagerService WorkflowManagerService;

    @Test
    public void registerFlowConfig() throws Exception {
        // String path = this.getClass().getResource("/flow/pointconfig.xml").getPath();
        // WorkflowManagerService.registerFlowConfig(new FileInputStream(path));
        WorkflowManagerService.registerFlowConfig(new FileInputStream("D:/IdeaProjects/min/hh-vue/hh-admin/src/main/resources/static/pointconfig.xml"));
    }


    @Test
    public void startNewWorkflow() {
        WorkflowManagerService.startNewWorkflow(FlowCodeEnum.projectFlow, "1");
    }

    @Test
    public void jumpFlow() throws Exception {
        WorkflowManagerService.jumpFlow(1641509255062360064L, "通过");
    }
}
