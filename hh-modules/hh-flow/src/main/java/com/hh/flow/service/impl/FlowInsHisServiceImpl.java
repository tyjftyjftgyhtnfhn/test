package com.hh.flow.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.domain.FlowInsHis;
import com.hh.flow.mapper.FlowInsHisMapper;
import com.hh.flow.service.IFlowInsHisService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import io.mybatis.mapper.example.ExampleWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 实例历史记录Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInsHisServiceImpl extends BaseServiceImpl<FlowInsHis, Long> implements IFlowInsHisService {
    @Resource
    private FlowInsHisMapper insHisMapper;

    @Override
    public FlowInsHisMapper getBaseMapper() {
        return insHisMapper;
    }

    @Override
    public List<FlowInsHis> queryByNewInstanceId(List<Long> instanceIds) {
        return insHisMapper.queryByNewInstanceId(instanceIds);
    }

    @Override
    public List<FlowInsHis> queryByInstanceId(List<Long> instanceIds) {
        return insHisMapper.queryByInstanceId(instanceIds);
    }

    @Override
    public ExampleWrapper<FlowInsHis, Long> buildExample(FlowInsHis flowInsHis) {
        ExampleWrapper<FlowInsHis, Long> wrapper = insHisMapper.wrapper();
        wrapper.eq(StringUtils.isNotBlank(flowInsHis.getNodeFrom()), FlowInsHis::getNodeFrom, flowInsHis.getNodeFrom());
        wrapper.contains(StringUtils.isNotBlank(flowInsHis.getNodeFromName()), FlowInsHis::getNodeFromName, flowInsHis.getNodeFromName());
        wrapper.eq(StringUtils.isNotBlank(flowInsHis.getNodeTo()), FlowInsHis::getNodeTo, flowInsHis.getNodeTo());
        wrapper.contains(StringUtils.isNotBlank(flowInsHis.getNodeToName()), FlowInsHis::getNodeToName, flowInsHis.getNodeToName());
        wrapper.eq(StringUtils.isNotBlank(flowInsHis.getUserCode()), FlowInsHis::getUserCode, flowInsHis.getUserCode());
        wrapper.contains(StringUtils.isNotBlank(flowInsHis.getUserName()), FlowInsHis::getUserName, flowInsHis.getUserName());
        wrapper.eq(ObjectUtil.isNotNull(flowInsHis.getInstanceId()), FlowInsHis::getInstanceId, flowInsHis.getInstanceId());
        wrapper.eq(StringUtils.isNotBlank(flowInsHis.getMessage()), FlowInsHis::getMessage, flowInsHis.getMessage());
        wrapper.eq(StringUtils.isNotBlank(flowInsHis.getConditionValue()), FlowInsHis::getConditionValue, flowInsHis.getConditionValue());
        return wrapper;
    }
}
