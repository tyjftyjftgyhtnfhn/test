package com.hh.flow.service.impl;

import com.hh.flow.domain.entity.FlowSkip;
import com.hh.flow.mapper.FlowSkipMapper;
import com.hh.flow.base.service.impl.FlowBaseServiceImpl;
import com.hh.flow.service.IFlowSkipService;
import com.hh.flow.utils.SqlHelper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

/**
 * 结点跳转关联Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowSkipServiceImpl extends FlowBaseServiceImpl<FlowSkip> implements IFlowSkipService {
    @Resource
    private FlowSkipMapper flowSkipMapper;

    @Override
    public FlowSkipMapper getBaseMapper() {
        return flowSkipMapper;
    }

    @Override
    public boolean deleteByNodeId(Long nodeId) {
        return SqlHelper.retBool(flowSkipMapper.deleteByNodeId(nodeId));
    }

    /**
     * 根据nodeIds删除
     *
     * @param nodeIds 需要删除的nodeIds
     * @return 结果
     */
    @Override
    public boolean deleteByNodeIds(List<Long> nodeIds)
    {
        return SqlHelper.retBool(flowSkipMapper.deleteByNodeIds(nodeIds));
    }

}
