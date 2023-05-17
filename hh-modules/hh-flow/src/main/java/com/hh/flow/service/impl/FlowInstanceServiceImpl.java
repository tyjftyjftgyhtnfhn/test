package com.hh.flow.service.impl;

import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.dto.FlowParams;
import com.hh.flow.dto.PageResult;
import com.hh.flow.enums.NodeType;
import com.hh.flow.facade.FlowManagerService;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.orm.service.impl.FlowBaseServiceImpl;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.flow.utils.AssertUtil;
// import com.hh.security.utils.SecurityUtils;
// import com.hh.system.api.LoginUser;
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
public class FlowInstanceServiceImpl extends FlowBaseServiceImpl<FlowInstance> implements IFlowInstanceService {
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
    public Object handle(Long id, String conditionValue, String message) {
        // TODO min 抽出角色权限
        // LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = new FlowParams();
        // flowParams.setCreateBy(user.getUser().getCreateBy());
        // flowParams.setNickName(user.getUser().getNickName());
        // Long[] roleIds = user.getUser().getRoleIds();
        // if (Objects.nonNull(roleIds)) {
        //     List<String> roleList = Arrays.stream(roleIds).map(roleId -> String.valueOf(roleId)).collect(Collectors.toList());
        //     flowParams.setRoles(roleList);
        // }
        flowManagerService.skipFlow(id, conditionValue, message, flowParams);
        return null;
    }

    @Override
    public PageResult<FlowInstance> toDoPage(FlowInstance flowInstance) {
        long total = instanceMapper.selectToDoCount(flowInstance);
        if (total > 0) {
            flowInstance.setNodeType(NodeType.BETWEEN.getKey());
            List<FlowInstance> list = instanceMapper.toDoPage(flowInstance);
            return new PageResult<>(list, total);
        }
        return PageResult.empty();
    }

    @Override
    public PageResult<FlowInstance> donePage(FlowInstance flowInstance) {
        long total = instanceMapper.selectDoneCount(flowInstance);
        if (total > 0) {
            List<FlowInstance> list = instanceMapper.donePage(flowInstance);
            return new PageResult<>(list, total);
        }
        return PageResult.empty();
    }
}
