package com.ruoyi.system.service.impl;

import com.alibaba.fastjson2.JSON;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.model.LoginUser;
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.ContractProcess;
import com.ruoyi.system.mapper.ContractProcessMapper;
import com.ruoyi.system.mapper.TestLeaveMapper;
import com.ruoyi.system.service.IContractProcessService;
import org.dromara.warm.flow.core.FlowEngine;
import org.dromara.warm.flow.core.dto.FlowParams;
import org.dromara.warm.flow.core.entity.Instance;
import org.dromara.warm.flow.core.entity.Task;
import org.dromara.warm.flow.core.service.InsService;
import org.dromara.warm.flow.core.service.TaskService;
import org.dromara.warm.flow.core.utils.IdUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 合同流程Service业务层处理
 *
 * @author ruoyi
 * @date 2025-04-30
 */
@Service
public class ContractProcessServiceImpl implements IContractProcessService
{
    @Autowired
    private ContractProcessMapper contractProcessMapper;

    @Resource
    private TestLeaveMapper testLeaveMapper;

    @Resource
    private InsService insService;

    @Resource
    private TaskService taskService;

    /**
     * 查询合同流程
     *
     * @param id 合同流程主键
     * @return 合同流程
     */
    @Override
    public ContractProcess selectContractProcessById(Long id)
    {
        return contractProcessMapper.selectContractProcessById(id);
    }

    /**
     * 查询合同流程列表
     *
     * @param contractProcess 合同流程
     * @return 合同流程
     */
    @Override
    public List<ContractProcess> selectContractProcessList(ContractProcess contractProcess)
    {
        return contractProcessMapper.selectContractProcessList(contractProcess);
    }

    /**
     * 新增合同流程
     *
     * @param contractProcess 合同流程
     * @return 结果
     */
    @Override
    public int insertContractProcess(ContractProcess contractProcess, String flowStatus)
    {
        // 设置流转参数
        Long id = IdUtils.nextId();
        contractProcess.setId(id);
        LoginUser user = SecurityUtils.getLoginUser();
        // 传递流程编码，绑定流程定义 【必传】
        FlowParams flowParams = FlowParams.build().flowCode("contract_process");
        // 设置办理人唯一标识，保存为流程实例的创建人 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递 【按需传】
        variable.put("businessData", contractProcess);
        variable.put("businessType", "contractProcess");
        // 条件表达式替换，判断是否满足某个任务的跳转条件  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        // 办理人表达式替换  【按需传】
        variable.put("handler1", Arrays.asList(4, "5", 100L));
        variable.put("handler2", 12L);
        variable.put("handler3", new Object[] {9, "10", 102L});
        variable.put("handler4", "15");
        Task task = FlowEngine.newTask().setId(55L);
        variable.put("handler5", task);
        variable.put("handler6", 77L);

        flowParams.variable(variable);
        // 自定义流程状态扩展
        if (StringUtils.isNotEmpty(flowStatus)) {
            flowParams.flowStatus(flowStatus).hisStatus(flowStatus);
        }

        // 新增请假表
        Instance instance = insService.start(String.valueOf(id), flowParams);
        contractProcess.setInstanceId(instance.getId());
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        contractProcess.setCreateTime(DateUtils.getNowDate());

        return contractProcessMapper.insertContractProcess(contractProcess);
    }

    /**
     * 修改合同流程
     *
     * @param contractProcess 合同流程
     * @return 结果
     */
    @Override
    public int updateContractProcess(ContractProcess contractProcess)
    {
        contractProcess.setUpdateTime(DateUtils.getNowDate());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    /**
     * 批量删除合同流程
     *
     * @param ids 需要删除的合同流程主键
     * @return 结果
     */
    @Override
    public int deleteContractProcessByIds(Long[] ids)
    {
        List<ContractProcess> contractProcessList = contractProcessMapper.selectContractProcessByIds(ids);
        if (contractProcessMapper.deleteContractProcessByIds(ids) > 0) {
            List<Long> instanceIds = contractProcessList.stream().map(ContractProcess::getInstanceId).collect(Collectors.toList());
            return insService.remove(instanceIds) ? 1: 0;
        }
        return 0;
    }

    /**
     * 删除合同流程信息
     *
     * @param id 合同流程主键
     * @return 结果
     */
    @Override
    public int deleteContractProcessById(Long id)
    {
        return contractProcessMapper.deleteContractProcessById(id);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public int handle(ContractProcess contractProcess, Long taskId, String skipType, String message, String nodeCode, String flowStatus) {
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        // 是通过流程还是退回流程 【必传】
        FlowParams flowParams = FlowParams.build().skipType(skipType);
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 如果需要任意跳转流程，传入此参数  【按需传】
        flowParams.nodeCode(nodeCode);
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message(message);

        // 设置办理人拥有的权限，办理中需要校验是否有权限办理 【必传】
        List<SysRole> roles = user.getUser().getRoles();
        List<String> permissionList = new ArrayList<>();
        if (Objects.nonNull(roles)) {
            permissionList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
        }
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());
        permissionList.add(user.getUser().getUserId().toString());
        flowParams.permissionFlag(permissionList);

        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        // 办理人表达式替换  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        flowParams.variable(variable);
        // 自定义流程状态扩展  【按需传】
        if (StringUtils.isNotEmpty(flowStatus)) {
            flowParams.flowStatus(flowStatus).hisStatus(flowStatus);
        }
        // 请假信息存入flowParams,方便查看历史审批数据  【按需传】
        flowParams.hisTaskExt(JSON.toJSONString(contractProcess));
        Instance instance = taskService.skip(taskId, flowParams);

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int rejectLast(ContractProcess contractProcess, Long taskId, String message, String flowStatus) {
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build();
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message(message);

        // 设置办理人拥有的权限，办理中需要校验是否有权限办理 【必传】
        List<SysRole> roles = user.getUser().getRoles();
        List<String> permissionList = new ArrayList<>();
        if (Objects.nonNull(roles)) {
            permissionList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
        }
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());
        permissionList.add(user.getUser().getUserId().toString());
        flowParams.permissionFlag(permissionList);

        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        // 办理人表达式替换  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        flowParams.variable(variable);
        // 自定义流程状态扩展  【按需传】
        if (StringUtils.isNotEmpty(flowStatus)) {
            flowParams.flowStatus(flowStatus).hisStatus(flowStatus);
        }
        // 请假信息存入flowParams,方便查看历史审批数据  【按需传】
        flowParams.hisTaskExt(JSON.toJSONString(contractProcess));
        Instance instance = taskService.rejectLast(taskId, flowParams);

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int taskBack(ContractProcess contractProcess, Long taskId, String message, String flowStatus) {
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build();
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message(message);

        // 设置办理人拥有的权限，办理中需要校验是否有权限办理 【必传】
        List<SysRole> roles = user.getUser().getRoles();
        List<String> permissionList = new ArrayList<>();
        if (Objects.nonNull(roles)) {
            permissionList = roles.stream().map(role -> "role:" + role.getRoleId()).collect(Collectors.toList());
        }
        permissionList.add("dept:" + SecurityUtils.getLoginUser().getUser().getDeptId());
        permissionList.add(user.getUser().getUserId().toString());
        flowParams.permissionFlag(permissionList);

        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        // 办理人表达式替换  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        flowParams.variable(variable);
        // 自定义流程状态扩展  【按需传】
        if (StringUtils.isNotEmpty(flowStatus)) {
            flowParams.flowStatus(flowStatus).hisStatus(flowStatus);
        }
        // 请假信息存入flowParams,方便查看历史审批数据  【按需传】
        flowParams.hisTaskExt(JSON.toJSONString(contractProcess));
        Instance instance = taskService.taskBack(taskId, flowParams);

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int revoke(String id) {
        ContractProcess contractProcess = selectContractProcessById(Long.valueOf(id));
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build();
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message("撤销流程");

        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        // 办理人表达式替换  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        flowParams.variable(variable);
        // 请假信息存入flowParams,方便查看历史审批数据  【按需传】
        flowParams.hisTaskExt(JSON.toJSONString(contractProcess));
        Instance instance = taskService.revoke(contractProcess.getInstanceId(), flowParams);

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public int taskBackByInsId(String id) {
        ContractProcess contractProcess = selectContractProcessById(Long.valueOf(id));
        // 设置流转参数
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = FlowParams.build();
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUser().getUserId().toString());
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message("撤销流程");

        // 流程变量
        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        // 办理人表达式替换  【按需传】
        variable.put("flag", String.valueOf(contractProcess.getProposedConditions()));
        flowParams.variable(variable);
        // 请假信息存入flowParams,方便查看历史审批数据  【按需传】
        flowParams.hisTaskExt(JSON.toJSONString(contractProcess));
        Instance instance = taskService.taskBackByInsId(contractProcess.getInstanceId(), flowParams);

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }

    @Override
    public int termination(ContractProcess contractProcess) {
        // 设置流转参数
        FlowParams flowParams = new FlowParams();
        LoginUser user = SecurityUtils.getLoginUser();
        // 作为审批意见保存到历史记录表  【按需传】
        flowParams.message("终止流程");
        // 作为办理人保存到历史记录表 【必传】
        flowParams.handler(user.getUserId().toString());

        Map<String, Object> variable = new HashMap<>();
        // 流程变量传递业务数据，按实际业务需求传递  【按需传】
        variable.put("businessType", "contractProcess");
        flowParams.variable(variable);

        Instance instance = taskService.terminationByInsId(contractProcess.getInstanceId(), flowParams);
        if (instance == null) {
            throw new ServiceException("流程实例不存在");
        }

        // 更新请假表
        contractProcess.setNodeCode(instance.getNodeCode());
        contractProcess.setNodeName(instance.getNodeName());
        contractProcess.setNodeType(instance.getNodeType());
        contractProcess.setFlowStatus(instance.getFlowStatus());
        return contractProcessMapper.updateContractProcess(contractProcess);
    }
}
