package com.hh.flow.service.impl;

import com.hh.common.utils.CommonAssert;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowFlowable;
import com.hh.flow.mapper.FlowFlowableMapper;
import com.hh.flow.service.IFlowFlowableService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 动态流程Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowFlowableServiceImpl extends BaseServiceImpl<FlowFlowable> implements IFlowFlowableService {
    @Resource
    private FlowFlowableMapper flowFlowableMapper;

    @Override
    public FlowFlowableMapper getBaseMapper() {
        return flowFlowableMapper;
    }

    @Override
    public List<FlowFlowable> queryByidWithUpdateLock(List<Long> infoIds) {
        CommonAssert.isFalse(infoIds == null || infoIds.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        for (int i = 0; i < infoIds.size(); i++) {
            CommonAssert.notNull(infoIds.get(i), "流程id不能为空!");
        }
        return flowFlowableMapper.queryByidWithUpdateLock(infoIds);
    }
}
