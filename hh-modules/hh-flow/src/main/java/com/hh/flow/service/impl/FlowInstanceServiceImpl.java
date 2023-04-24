package com.hh.flow.service.impl;

import com.hh.common.utils.AssertUtil;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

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
    public List<FlowInstance> getList(FlowInstance flowInstance) {
        return instanceMapper.getList(flowInstance);
    }
}
