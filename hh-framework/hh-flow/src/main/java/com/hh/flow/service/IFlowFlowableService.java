package com.hh.flow.service;

import com.hh.flow.domain.FlowFlowable;
import com.hh.mybatis.service.IBaseService;

import java.util.List;

/**
 * 动态流程Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowFlowableService extends IBaseService<FlowFlowable> {

    /**
     * 根据id集合进行查询 行锁
     *
     * @param infoIds
     * @return
     */
    List<FlowFlowable> queryByidWithUpdateLock(List<Long> infoIds);
}
