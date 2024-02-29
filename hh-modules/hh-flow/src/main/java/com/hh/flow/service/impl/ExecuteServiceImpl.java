package com.hh.flow.service.impl;

import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.domain.Flow;
import com.hh.flow.service.ExecuteService;
import com.hh.satoken.helper.LoginHelper;
import com.hh.system.api.model.LoginUser;
import com.hh.tenant.helper.TenantHelper;
import com.warm.flow.core.dto.FlowParams;
import com.warm.flow.core.entity.Instance;
import com.warm.flow.core.service.InsService;
import com.warm.flow.orm.entity.FlowInstance;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * @author minliuhua
 * @description: 流程执行serviceImpl
 * @date: 2023/5/29 13:09
 */
@Service
public class ExecuteServiceImpl implements ExecuteService {

    @Resource
    private InsService insService;


    @Override
    public void startFlow(Flow flow, String tableName) {
        Long id = IdUtils.snowflakeId();
        LoginUser user = LoginHelper.get();
        FlowParams flowParams = FlowParams.build().flowCode(tableName)
                .createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .tenantId(TenantHelper.getTenantId());
        Instance instance = insService.start(String.valueOf(id), flowParams);
        flow.setId(id);
        flow.setInstanceId(instance.getId());
        flow.setNodeCode(instance.getNodeCode());
        flow.setNodeName(instance.getNodeName());
        flow.setFlowStatus(instance.getFlowStatus());
    }
}
