package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.enums.FlowType;
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import com.hh.test.domain.TestLeave;
import com.hh.test.mapper.TestLeaveMapper;
import com.hh.test.service.ITestLeaveService;
import com.monkey.flow.core.webService.DefAppService;
import com.monkey.flow.core.webService.InsAppService;
import com.monkey.flow.core.domain.dto.FlowParams;
import com.monkey.flow.core.domain.entity.FlowInstance;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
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
public class TestLeaveServiceImpl extends BaseServiceImpl<TestLeaveMapper, TestLeave> implements ITestLeaveService
{

    @Resource
    private DefAppService defAppService;

    @Resource
    private InsAppService insAppService;

    @Override
    public QueryWrapper buildWrapper(TestLeave testLeave) {
        Map<String, Object> params = testLeave.getParams();
        QueryWrapper query = QueryWrapper.create()
                .where(test_leave.type.eq(testLeave.getType()))
                .and(test_leave.day.eq(testLeave.getDay()))
                .and(test_leave.flow_status.eq(testLeave.getFlowStatus()))
                .and(test_leave.create_by.eq(testLeave.getCreateBy()))
                .and(test_leave.create_time.between(params.get("beginCreateTime"), params.get("endCreateTime"))
                        .when(!ObjectUtil.hasNull(params.get("beginCreateTime"), params.get("endCreateTime"))));
        return query;
    }

    @Override
    public boolean startFlow(TestLeave testLeave) {

        Long id = IdUtils.snowflakeId();
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().flowCode(FlowType.TEST_LEAVE.getKey())
                .createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .ext(FlowType.TEST_LEAVE.name())
                .tenantId(SecurityUtils.getLoginUser().getDeptId());
        FlowInstance flowInstance = insAppService.startFlow(String.valueOf(id), flowParams);
        testLeave.setId(id);
        testLeave.setInstanceId(flowInstance.getId());
        testLeave.setNodeType(flowInstance.getNodeType());
        testLeave.setFlowStatus(flowInstance.getFlowStatus());
        return save(testLeave);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteLeave(List<Long> ids) {
        List<TestLeave> leaveList = listByIds(ids);
        if (removeByIds(ids)) {
            List<Long> instanceIds = leaveList.stream().map(TestLeave::getInstanceId).collect(Collectors.toList());
            return insAppService.removeTask(instanceIds);
        }
        return false;
    }

    @Override
    public boolean submit(Long id) {
        TestLeave testLeave = getById(id);
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().flowCode(FlowType.TEST_LEAVE.getKey())
                .createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName());
        List<SysRole> roles = user.getUser().getRoles();
        if (Objects.nonNull(roles)) {
            List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
            flowParams.setPermissionFlag(roleList);
        }
        FlowInstance flowInstance = insAppService.skipFlow(testLeave.getInstanceId(), null, flowParams);
        testLeave.setFlowStatus(flowInstance.getFlowStatus());
        testLeave.setNodeType(flowInstance.getNodeType());
        return updateById(testLeave);
    }

}
