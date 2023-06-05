package com.hh.flow.service.impl;

import com.hh.flow.enums.FlowType;
import com.hh.flow.mapper.FlowExecuteMapper;
import com.hh.flow.service.FlowExecuteService;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import com.monkey.flow.DefAppService;
import com.monkey.flow.InsAppService;
import com.monkey.flow.domain.dto.FlowParams;
import com.monkey.flow.domain.entity.FlowHisTask;
import com.monkey.flow.domain.entity.FlowInstance;
import com.monkey.flow.enums.NodeType;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * @description:  流程实例impl
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */

@Service
public class FlowExecuteServiceImpl implements FlowExecuteService {

    @Resource
    private FlowExecuteMapper executeMapper;

    @Resource
    private DefAppService defAppService;

    @Resource
    private InsAppService insAppService;

    /**
     * 办理
     * @param id
     * @param conditionValue
     * @param message
     * @return
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean handle(Long id, String conditionValue, String message)
    {
       LoginUser user = SecurityUtils.getLoginUser();
       FlowParams flowParams = FlowParams.build().flowCode(FlowType.TEST_LEAVE.getKey())
               .createBy(user.getUser().getUserId().toString())
               .nickName(user.getUser().getNickName());
       List<SysRole> roles = user.getUser().getRoles();
       if (Objects.nonNull(roles)) {
           List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
           flowParams.setPermissionFlag(roleList);
       }
        FlowInstance flowInstance = insAppService.skipFlow(id, conditionValue, message, flowParams);
        executeMapper.updateStatus(flowInstance);
        return true;
    }

    @Override
    public List<FlowInstance> toDoList(FlowInstance flowInstance) {
        flowInstance.setNodeType(NodeType.BETWEEN.getKey());
        List<FlowInstance> list = executeMapper.toDoList(flowInstance);
        return list;
    }

    @Override
    public List<FlowHisTask> doneList(FlowInstance flowInstance) {
        flowInstance.setNodeType(NodeType.START.getKey());
         List<FlowInstance> flowInstances = executeMapper.doneList(flowInstance);
         List<Long> ids = flowInstances.stream().map(FlowInstance::getId).collect(Collectors.toList());
         List<FlowHisTask> flowHisTasks = executeMapper.hisTaskList(ids);
         Map<Long, FlowInstance> flowInstanceMap = flowInstances.stream()
                 .collect(Collectors.toMap(FlowInstance::getId, instance -> instance));
         flowHisTasks.forEach(flowHisTask -> {
             flowHisTask.setBusinessId(flowInstanceMap.get(flowHisTask.getInstanceId()).getBusinessId());
             flowHisTask.setCreateBy(flowInstanceMap.get(flowHisTask.getInstanceId()).getCreateBy());
         });
        return flowHisTasks;
    }
}
