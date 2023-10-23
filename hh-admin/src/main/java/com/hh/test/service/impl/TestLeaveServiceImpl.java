package com.hh.test.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.uuid.IdUtils;
import com.hh.flow.service.ExecuteService;
import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.hh.system.api.domain.SysRole;
import com.hh.test.domain.TestLeave;
import com.hh.test.enums.FlowType;
import com.hh.test.mapper.TestLeaveMapper;
import com.hh.test.service.ITestLeaveService;
import com.mybatisflex.core.query.QueryWrapper;
import com.warm.flow.core.domain.dto.FlowParams;
import com.warm.flow.core.domain.entity.FlowInstance;
import com.warm.flow.core.enums.SkipType;
import com.warm.flow.core.service.InsService;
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
public class TestLeaveServiceImpl extends BaseServiceImpl<TestLeaveMapper, TestLeave> implements ITestLeaveService {

    @Resource
    private InsService insService;

    @Resource
    private ExecuteService executeService;


    @Override
    public QueryWrapper buildWrapper(TestLeave testLeave) {
        Map<String, Object> params = testLeave.getParams();
        QueryWrapper query = QueryWrapper.create()
                .where(test_leave.type.eq(testLeave.getType()))
                .and(test_leave.day.eq(testLeave.getDay()))
                .and(test_leave.flow_status.eq(testLeave.getFlowStatus()))
                .and(test_leave.create_by.eq(testLeave.getCreateBy()))
                .and(test_leave.create_time.between(params.get("beginCreateTime"), params.get("endCreateTime"))
                        .when(!ObjectUtil.hasNull(params.get("beginCreateTime"), params.get("endCreateTime"))))
                .orderBy(test_leave.create_time.desc());
        return query;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean startFlow(TestLeave testLeave) {

        FlowType testLeaveSerial = getFlowType(testLeave);
        Long id = IdUtils.snowflakeId();
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().flowCode(testLeaveSerial.getKey())
                .createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .tenantId(SecurityUtils.getLoginUser().getDeptId());
        FlowInstance instance = insService.start(String.valueOf(id), flowParams);
        testLeave.setId(id);
        testLeave.setInstanceId(instance.getId());
        testLeave.setNodeCode(instance.getNodeCode());
        testLeave.setNodeName(instance.getNodeName());
        testLeave.setFlowStatus(instance.getFlowStatus());
        return save(testLeave);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteLeave(List<Long> ids) {
        List<TestLeave> leaveList = listByIds(ids);
        if (removeByIds(ids)) {
            List<Long> instanceIds = leaveList.stream().map(TestLeave::getInstanceId).collect(Collectors.toList());
            return insService.remove(instanceIds);
        }
        return false;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean submit(Long id) {
        TestLeave testLeave = getById(id);
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .skipType(SkipType.PASS.getKey());
        List<SysRole> roles = user.getUser().getRoles();
        if (Objects.nonNull(roles)) {
            List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
            flowParams.setPermissionFlag(roleList);
        }
        FlowInstance instance = insService.skipByInsId(testLeave.getInstanceId(), flowParams);
        testLeave.setNodeCode(instance.getNodeCode());
        testLeave.setNodeName(instance.getNodeName());
        testLeave.setFlowStatus(instance.getFlowStatus());
        return updateById(testLeave);
    }

    /**
     * 流程处理
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean handle(TestLeave testLeave, Long taskId, String skipType, String message) {
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build().createBy(user.getUser().getUserId().toString())
                .nickName(user.getUser().getNickName())
                .skipType(skipType)
                .message(message);
        List<SysRole> roles = user.getUser().getRoles();
        if (Objects.nonNull(roles)) {
            List<String> roleList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
            flowParams.setPermissionFlag(roleList);
        }

        // 互斥流程
        if (testLeave.getType() == 1 || testLeave.getType() == 4) {
            // 如果是组长审批节点 需要判断请假时间确定跳转策略
            if (testLeave.getDay() >= 4) {
                flowParams.skipCondition("请假天数大于等于4");
            } else {
                flowParams.skipCondition("请假天数小于4");
            }
        }

        FlowInstance instance = insService.skip(taskId, flowParams);
        testLeave.setNodeCode(instance.getNodeCode());
        testLeave.setNodeName(instance.getNodeName());
        testLeave.setFlowStatus(instance.getFlowStatus());
        updateById(testLeave);
        return true;
    }

    private static FlowType getFlowType(TestLeave testLeave) {
        FlowType testLeaveSerial = FlowType.TEST_LEAVE_SERIAL1;
        if (testLeave.getType() == 1) {
            testLeaveSerial = FlowType.TEST_LEAVE_SERIAL2;
        } else if (testLeave.getType() == 2) {
            testLeaveSerial = FlowType.TEST_LEAVE_PARALLEL1;
        } else if (testLeave.getType() == 3) {
            testLeaveSerial = FlowType.TEST_LEAVE_PARALLEL2;
        } else if (testLeave.getType() == 4) {
            testLeaveSerial = FlowType.TEST_LEAVE_SERIAL3;
        }
        return testLeaveSerial;
    }
}
