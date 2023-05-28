package com.hh.test.service.impl;


import com.hh.flow.dto.FlowParams;
import com.hh.flow.enums.ApprovalAction;
import com.hh.flow.facade.FlowManagerService;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.Arrays;


@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
public class FlowTest {

    @Resource
    private FlowManagerService flowManagerService;

    public FlowParams getUser() {
        FlowParams flowParams = new FlowParams();
        flowParams.setFlowCode("leaveFlow");
        flowParams.setCreateBy("zhangshan");
        flowParams.setNickName("张三");
        flowParams.setPermissionFlag(Arrays.asList("xianren"));
        return flowParams;
    }

    @Test
    public void deployFlow() throws Exception {
        flowManagerService.deployFlow();
    }


    @Test
    public void startFlow() {
        flowManagerService.startFlow("1", getUser());
    }

    @Test
    public void skipFlow() throws Exception {
        // flowManagerService.skipFlow(1642241652926058496L, "驳回", getUser());
        // flowManagerService.skipFlow(1642241652926058496L, null, getUser());
        flowManagerService.skipFlow(1646900555861331968L, ApprovalAction.SUBMIT.getKey(), getUser());
        flowManagerService.skipFlow(1646900555861331968L, ApprovalAction.PASS.getKey(), getUser());
        // flowManagerService.skipFlow(1643081321913913344L, "审批通过", getUser());
        // flowManagerService.skipFlow(1643081321913913344L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
        // flowManagerService.skipFlow(1641692115014651904L, "审批通过", getUser());
    }
}
