package com.hh.flow.service.impl;

import com.hh.flow.enums.FlowType;
import com.hh.flow.mapper.ExecuteMapper;
import com.hh.flow.service.HhExecuteService;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import com.warm.flow.core.domain.dto.FlowParams;
import com.warm.flow.core.domain.entity.FlowInstance;
import com.warm.flow.core.service.InsService;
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
public class HhExecuteServiceImpl implements HhExecuteService {

    @Resource
    private ExecuteMapper executeMapper;

    @Resource
    private InsService insService;

    /**
     * 办理
     * @param id
     * @param skipType
     * @param message
     * @return
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean handle(Long id, String skipType, String message)
    {
       LoginUser user = SecurityUtils.getLoginUser();
       FlowParams flowParams = FlowParams.build().flowCode(FlowType.TEST_LEAVE.getKey())
               .createBy(user.getUser().getUserId().toString())
               .nickName(user.getUser().getNickName())
               .skipType(skipType)
               .message(message);
       List<SysRole> roles = user.getUser().getRoles();
       if (Objects.nonNull(roles)) {
           List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
           flowParams.setPermissionFlag(roleList);
       }
        FlowInstance flowInstance = insService.skipFlow(id, flowParams);
        executeMapper.updateStatus(flowInstance);
        return true;
    }
}
