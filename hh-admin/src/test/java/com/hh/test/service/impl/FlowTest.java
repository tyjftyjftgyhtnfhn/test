package com.hh.test.service.impl;


import com.hh.flow.DefAppService;
import com.hh.flow.InsAppService;
import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.domain.dto.FlowParams;
import com.hh.flow.enums.ApprovalAction;
import com.hh.flow.enums.BusinessTables;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.utils.IdUtils;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.Arrays;


@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
public class FlowTest {

    @Resource
    private DefAppService defAppService;

    @Resource
    private InsAppService insAppService;

    public FlowParams getUser() {
        FlowParams flowParams = FlowParams.build().flowCode("leaveFlow")
                .createBy("zhangshan")
                .nickName("张三")
                .permissionFlag(Arrays.asList("xianren"))
                .ext(BusinessTables.TEST_LEAVE.name());
        return flowParams;
    }

    @Test
    public void deployFlow() throws Exception {
        defAppService.deployFlow();
    }


    @Test
    public void startFlow() {
        insAppService.startFlow("1", getUser());
    }

    @Test
    public void skipFlow() throws Exception {
        // flowManagerService.skipFlow(1642241652926058496L, "驳回", getUser());
        // flowManagerService.skipFlow(1642241652926058496L, null, getUser());
        insAppService.skipFlow(1646900555861331968L, null, getUser());
        insAppService.skipFlow(1646900555861331968L, ApprovalAction.PASS.getKey(), getUser());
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
