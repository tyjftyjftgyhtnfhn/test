package com.hh.flow.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.domain.FlowSkip;
import com.hh.flow.mapper.FlowSkipMapper;
import com.hh.flow.service.IFlowSkipService;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

import static com.hh.flow.domain.tables.FlowSkipTableDef.flow_skip;

/**
 * 结点跳转关联Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowSkipServiceImpl extends BaseServiceImpl<FlowSkip> implements IFlowSkipService {
    @Resource
    private FlowSkipMapper flowSkipMapper;

    @Override
    public FlowSkipMapper getBaseMapper() {
        return flowSkipMapper;
    }

    @Override
    public QueryWrapper buildWrapper(FlowSkip flowSkip) {
        QueryWrapper query = QueryWrapper.create();
        query.and(flow_skip.definition_id.eq(flowSkip.getDefinitionId()));
        query.and(flow_skip.node_id.eq(flowSkip.getNodeId()));
        query.and(flow_skip.now_node_code.eq(flowSkip.getNowNodeCode()).when(StringUtils.isNotBlank(flowSkip.getNowNodeCode())));
        query.and(flow_skip.next_node_code.eq(flowSkip.getNextNodeCode()).when(StringUtils.isNotBlank(flowSkip.getNextNodeCode())));
        query.and(flow_skip.condition_value.eq(flowSkip.getConditionValue()).when(StringUtils.isNotBlank(flowSkip.getConditionValue())));
        return query;
    }

    @Override
    public int deleteByNodeId(Long nodeId) {
        return flowSkipMapper.deleteByNodeId(nodeId);
    }

    /**
     * 根据nodeIds删除
     *
     * @param nodeIds 需要删除的nodeIds
     * @return 结果
     */
    @Override
    public int deleteByNodeIds(List<Long> nodeIds)
    {
        return flowSkipMapper.deleteByNodeIds(nodeIds);
    }

}
