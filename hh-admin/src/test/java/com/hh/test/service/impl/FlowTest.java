package com.hh.test.service.impl;


import com.hh.flow.enums.FlowCodeEnum;
import com.hh.flow.facade.FlowManagerService;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.io.FileInputStream;


@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
public class FlowTest {

    @Resource
    private FlowManagerService flowManagerService;

    @Test
    public void deployFlow() throws Exception {
        // String path = this.getClass().getResource("/flow/pointconfig.xml").getPath();
        // WorkflowManagerService.registerFlowConfig(new FileInputStream(path));
        flowManagerService.deployFlow(new FileInputStream("D:/IdeaProjects/min/hh-vue/hh-admin/src/main/resources/static/pointconfig.xml"));
    }


    @Test
    public void startNewWorkflow() {
        flowManagerService.startFlow(FlowCodeEnum.projectFlow, "1");
    }

    @Test
    public void jumpFlow() throws Exception {
        // flowManagerService.skipFlow(1641692115014651904L, "驳回");
        flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过");
    }
}
