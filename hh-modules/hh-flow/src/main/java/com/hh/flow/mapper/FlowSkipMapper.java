package com.hh.flow.mapper;

import com.hh.flow.domain.FlowSkip;
import com.hh.mybatis.mapper.BaseMapper;

/**
 * 结点跳转关联Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowSkipMapper extends BaseMapper<FlowSkip> {

    /**
     * 根据nodeId删除
     *
     * @param nodeId 需要删除的nodeId
     * @return 结果
     */
    int deleteByNodeId(Long nodeId);
}
