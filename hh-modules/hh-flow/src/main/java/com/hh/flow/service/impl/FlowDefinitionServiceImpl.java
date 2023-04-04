package com.hh.flow.service.impl;

import com.hh.flow.domain.FlowDefinition;
import com.hh.flow.mapper.FlowDefinitionMapper;
import com.hh.flow.service.IFlowDefinitionService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 流程定义Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowDefinitionServiceImpl extends BaseServiceImpl<FlowDefinition> implements IFlowDefinitionService {
    @Resource
    private FlowDefinitionMapper definitionMapper;

    @Override
    public FlowDefinitionMapper getBaseMapper() {
        return definitionMapper;
    }

    @Override
    public List<FlowDefinition> queryByCodeList(List<String> flowCodeList) {
        return definitionMapper.queryByCodeList(flowCodeList);
    }

    @Override
    public void closeFlowByCodeList(List<String> flowCodeList) {
        definitionMapper.closeFlowByCodeList(flowCodeList);
    }
}
