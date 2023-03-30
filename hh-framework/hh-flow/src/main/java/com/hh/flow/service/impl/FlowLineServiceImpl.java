package com.hh.flow.service.impl;

import com.hh.flow.domain.FlowLine;
import com.hh.flow.mapper.FlowLineMapper;
import com.hh.flow.service.IFlowLineService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 结点跳转关联Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowLineServiceImpl extends BaseServiceImpl<FlowLine> implements IFlowLineService {
    @Resource
    private FlowLineMapper flowLineMapper;

    @Override
    public FlowLineMapper getBaseMapper() {
        return flowLineMapper;
    }
}
