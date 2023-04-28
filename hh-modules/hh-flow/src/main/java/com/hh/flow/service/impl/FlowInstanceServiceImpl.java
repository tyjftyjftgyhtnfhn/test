package com.hh.flow.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.AssertUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.domain.FlowParams;
import com.hh.flow.facade.FlowManagerService;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * 流程实例Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInstanceServiceImpl extends BaseServiceImpl<FlowInstance, Long> implements IFlowInstanceService {
    @Resource
    private FlowInstanceMapper instanceMapper;

    @Resource
    private FlowManagerService flowManagerService;

    @Override
    public FlowInstanceMapper getBaseMapper() {
        return instanceMapper;
    }

    @Override
    public List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds) {
        AssertUtil.isFalse(definitionIds == null || definitionIds.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        for (int i = 0; i < definitionIds.size(); i++) {
            AssertUtil.isNull(definitionIds.get(i), "流程定义id不能为空!");
        }
        return instanceMapper.queryByidWithUpdateLock(definitionIds);
    }

    @Override
    public List<FlowInstance> getList(FlowInstance flowInstance) {
        return instanceMapper.getList(flowInstance);
    }

    @Override
    public Object handle(Long id, String conditionValue, String message) {
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = new FlowParams();
        flowParams.setCreateBy(user.getUser().getCreateBy());
        flowParams.setNickName(user.getUser().getNickName());
        Long[] roleIds = user.getUser().getRoleIds();
        if (Objects.nonNull(roleIds)) {
            List<String> roleList = Arrays.stream(roleIds).map(roleId -> String.valueOf(roleId)).collect(Collectors.toList());
            flowParams.setRoles(roleList);
        }
        flowManagerService.skipFlow(id, conditionValue, message, flowParams);
        return null;
    }

    @Override
    public ExampleWrapper<FlowInstance, Long> buildExample(FlowInstance flowInstance) {
        ExampleWrapper<FlowInstance, Long> wrapper = instanceMapper.wrapper();
        wrapper.contains(StringUtils.isNotBlank(flowInstance.getBusinessId()), FlowInstance::getBusinessId, flowInstance.getBusinessId());
        wrapper.contains(StringUtils.isNotBlank(flowInstance.getNodeCode()), FlowInstance::getNodeCode, flowInstance.getNodeCode());
        wrapper.contains(StringUtils.isNotBlank(flowInstance.getNodeName()), FlowInstance::getNodeName, flowInstance.getNodeName());
        wrapper.eq(ObjectUtil.isNotNull(flowInstance.getFlowStatus()), FlowInstance::getFlowStatus, flowInstance.getFlowStatus());
        wrapper.eq(StringUtils.isNotBlank(flowInstance.getFlowVersion()), FlowInstance::getFlowVersion, flowInstance.getFlowVersion());
        wrapper.contains(StringUtils.isNotBlank(flowInstance.getUserCode()), FlowInstance::getUserCode, flowInstance.getUserCode());
        wrapper.contains(StringUtils.isNotBlank(flowInstance.getUserName()), FlowInstance::getUserName, flowInstance.getUserName());
        wrapper.eq(ObjectUtil.isNotNull(flowInstance.getDefinitionId()), FlowInstance::getDefinitionId, flowInstance.getDefinitionId());
        return wrapper;
    }
}
