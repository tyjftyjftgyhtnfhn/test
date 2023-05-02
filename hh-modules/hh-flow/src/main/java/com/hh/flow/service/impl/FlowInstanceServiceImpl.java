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
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

import static com.hh.flow.domain.tables.FlowInstanceTableDef.flow_instance;

/**
 * 流程实例Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInstanceServiceImpl extends BaseServiceImpl<FlowInstance> implements IFlowInstanceService {
    @Resource
    private FlowInstanceMapper instanceMapper;

    @Resource
    private FlowManagerService flowManagerService;

    @Override
    public FlowInstanceMapper getBaseMapper() {
        return instanceMapper;
    }

    @Override
    public QueryWrapper buildWrapper(FlowInstance flowInstance) {
        QueryWrapper query = QueryWrapper.create();
        query.and(flow_instance.node_name.like(flowInstance.getNodeName()).when(StringUtils.isNotBlank(flowInstance.getNodeName())));
        query.and(flow_instance.flow_status.eq(flowInstance.getFlowStatus()));
        query.and(flow_instance.flow_version.eq(flowInstance.getFlowVersion()).when(StringUtils.isNotBlank(flowInstance.getFlowVersion())));
        query.and(flow_instance.user_name.like(flowInstance.getUserName()).when(StringUtils.isNotBlank(flowInstance.getUserName())));
        query.and(flow_instance.create_by.eq(flowInstance.getCreateBy()).when(StringUtils.isNotBlank(flowInstance.getCreateBy())));
        query.and(flow_instance.create_time.eq(flowInstance.getCreateTime()));
        return query;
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

}
