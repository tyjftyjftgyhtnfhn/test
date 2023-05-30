package com.hh.flow.service.impl;

import com.hh.enums.FlowType;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.dto.FlowParams;
import com.hh.flow.facade.FlowManagerService;
import com.hh.flow.mapper.FlowMapper;
import com.hh.flow.service.InstanceService;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * @description:  流程实例impl
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */

@Service
public class InstanceServiceImpl implements InstanceService {

    @Resource
    private FlowManagerService flowManagerService;
    @Resource
    private FlowMapper flowMapper;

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
       FlowParams flowParams = FlowParams.build().flowCode(FlowType.leaveFlow.getKey())
               .createBy(user.getUser().getUserId().toString())
               .nickName(user.getUser().getNickName());
       List<SysRole> roles = user.getUser().getRoles();
       if (Objects.nonNull(roles)) {
           List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
           flowParams.setPermissionFlag(roleList);
       }
        FlowInstance flowInstance = flowManagerService.skipFlow(id, conditionValue, message, flowParams);
        flowMapper.updateStatus(flowInstance);
        return true;
    }
}
