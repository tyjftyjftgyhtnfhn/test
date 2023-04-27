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
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;
import com.hh.test.mapper.TestLeaveMapper;
import com.hh.test.domain.TestLeave;
import com.hh.test.service.ITestLeaveService;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * OA 请假申请Service业务层处理
 *
 * @author hh
 * @date 2023-04-07
 */
@Service
public class TestLeaveServiceImpl extends BaseServiceImpl<TestLeave, Long> implements ITestLeaveService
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
    // @Transactional(rollbackFor = Exception.class)
    public boolean approve(Long id) {
        TestLeave testLeave = getBaseMapper().selectById(id);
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

    @Override
    public ExampleWrapper<TestLeave, Long> buildExample(TestLeave testLeave) {
        Map<String, Object> params = testLeave.getParams();
        ExampleWrapper<TestLeave, Long> wrapper = testLeaveMapper.wrapper();
        wrapper.eq(ObjectUtil.isNotNull(testLeave.getType()), TestLeave::getType, testLeave.getType());
        wrapper.eq(ObjectUtil.isNotNull(testLeave.getDay()), TestLeave::getDay, testLeave.getDay());
        wrapper.eq(ObjectUtil.isNotNull(testLeave.getFlowStatus()), TestLeave::getFlowStatus, testLeave.getFlowStatus());
        wrapper.eq(StringUtils.isNotBlank(testLeave.getCreateBy()), TestLeave::getCreateBy, testLeave.getCreateBy());
        wrapper.between(!ObjectUtil.hasNull(params.get("beginCreateTime"), params.get("endCreateTime")),
                TestLeave::getCreateTime ,params.get("beginCreateTime"), params.get("endCreateTime"));
        return wrapper;
    }
}
