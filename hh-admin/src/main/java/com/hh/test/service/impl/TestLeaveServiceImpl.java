package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.enums.FlowType;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.domain.FlowParams;
import com.hh.flow.facade.FlowManagerService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.test.domain.TestLeave;
import com.hh.test.mapper.TestLeaveMapper;
import com.hh.test.service.ITestLeaveService;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

import static com.hh.test.domain.tables.TestLeaveTableDef.test_leave;

/**
 * OA 请假申请Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestLeaveServiceImpl extends BaseServiceImpl<TestLeave> implements ITestLeaveService
{
    @Resource
    private TestLeaveMapper testLeaveMapper;

    @Resource
    private FlowManagerService flowManagerService;

    @Override
    public TestLeaveMapper getBaseMapper() {
        return testLeaveMapper;
    }

    @Override
    public QueryWrapper buildWrapper(TestLeave testLeave) {
        Map<String, Object> params = testLeave.getParams();
        QueryWrapper query = QueryWrapper.create();
        query.and(test_leave.type.eq(testLeave.getType()));
        query.and(test_leave.day.eq(testLeave.getDay()));
        query.and(test_leave.flow_status.eq(testLeave.getFlowStatus()));
        query.and(test_leave.create_by.eq(testLeave.getCreateBy()).when(StringUtils.isNotBlank(testLeave.getCreateBy())));
        query.and(test_leave.create_time.between(params.get("beginCreateTime"), params.get("endCreateTime"))
                .when(!ObjectUtil.hasNull(params.get("beginCreateTime"), params.get("endCreateTime"))));
        return query;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean approve(Long id) {
        TestLeave testLeave = selectById(id);
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = new FlowParams();
        flowParams.setFlowCode(FlowType.leaveFlow.getKey());
        flowParams.setCreateBy(user.getUser().getCreateBy());
        flowParams.setNickName(user.getUser().getNickName());
        Long[] roleIds = user.getUser().getRoleIds();
        if (Objects.nonNull(roleIds)) {
            List<String> roleList = Arrays.stream(roleIds).map(roleId -> String.valueOf(roleId)).collect(Collectors.toList());
            flowParams.setRoles(roleList);
        }
        FlowInstance flowInstance = flowManagerService.startFlow(String.valueOf(id), flowParams);
        flowInstance = flowManagerService.skipFlow(flowInstance.getId(), "提交", flowParams);
        testLeave.setFlowStatus(flowInstance.getFlowStatus());
        updateById(testLeave);
        return true;
    }

}
