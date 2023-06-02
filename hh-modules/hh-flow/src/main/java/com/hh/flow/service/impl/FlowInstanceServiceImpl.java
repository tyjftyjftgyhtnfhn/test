package com.hh.flow.service.impl;

import com.hh.flow.DefAppService;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.entity.FlowHisTask;
import com.hh.flow.domain.entity.FlowInstance;
import com.hh.flow.domain.dto.PageResult;
import com.hh.flow.enums.NodeType;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.base.service.impl.FlowBaseServiceImpl;
import com.hh.flow.service.IFlowHisTaskService;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.flow.utils.AssertUtil;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;
import java.util.Map;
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
    private DefAppService defAppService;

    @Resource
    private IFlowHisTaskService hisTaskService;

    @Override
    public FlowInstanceMapper getBaseMapper() {
        return instanceMapper;
    }

    @Override
    public List<FlowInstance> queryByidWithUpdateLock(List<Long> instanceIds) {
        AssertUtil.isFalse(instanceIds == null || instanceIds.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        for (int i = 0; i < instanceIds.size(); i++) {
            AssertUtil.isNull(instanceIds.get(i), "流程定义id不能为空!");
        }
        return instanceMapper.queryByidWithUpdateLock(instanceIds);
    }

    @Override
    public PageResult<FlowInstance> toDoPage(FlowInstance flowInstance) {
        flowInstance.setNodeType(NodeType.BETWEEN.getKey());
        long total = instanceMapper.selectToDoCount(flowInstance);
        if (total > 0) {
            List<FlowInstance> list = instanceMapper.toDoPage(flowInstance);
            return new PageResult<>(list, total);
        }
        return PageResult.empty();
    }

    @Override
    public PageResult<FlowHisTask> donePage(FlowInstance flowInstance) {
        flowInstance.setNodeType(NodeType.START.getKey());
        long total = instanceMapper.selectDoneCount(flowInstance);
        if (total > 0) {
            List<FlowInstance> flowInstances = instanceMapper.donePage(flowInstance);
            List<Long> ids = flowInstances.stream().map(FlowInstance::getId).collect(Collectors.toList());
            List<FlowHisTask> flowHisTasks = hisTaskService.donePage(ids);
            Map<Long, FlowInstance> flowInstanceMap = flowInstances.stream()
                    .collect(Collectors.toMap(FlowInstance::getId, instance -> instance));
            flowHisTasks.forEach(flowHisTask -> {
                flowHisTask.setBusinessId(flowInstanceMap.get(flowHisTask.getInstanceId()).getBusinessId());
                flowHisTask.setCreateBy(flowInstanceMap.get(flowHisTask.getInstanceId()).getCreateBy());
            });
            return new PageResult<>(flowHisTasks, total);
        }
        return PageResult.empty();
    }
}
