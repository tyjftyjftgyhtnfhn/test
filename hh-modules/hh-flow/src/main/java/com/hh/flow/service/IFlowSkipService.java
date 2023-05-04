package com.hh.flow.service;

import com.hh.flow.domain.FlowSkip;
import com.hh.mybatis.service.IBaseService;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 结点跳转关联Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowSkipService extends IBaseService<FlowSkip> {

    /**
     * 根据nodeId删除
     *
     * @param nodeId 需要删除的nodeId
     * @return 结果
     */
    boolean deleteByNodeId(Long nodeId);

    /**
     * 根据nodeIds删除
     *
     * @param nodeIds 需要删除的nodeIds
     * @return 结果
     */
    boolean deleteByNodeIds(List<Long> nodeIds);
}
