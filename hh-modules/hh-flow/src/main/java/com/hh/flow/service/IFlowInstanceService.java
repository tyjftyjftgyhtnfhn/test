package com.hh.flow.service;

import com.hh.flow.domain.FlowInstance;
import com.hh.mybatis.domain.PageDomain;
import com.hh.mybatis.service.IBaseService;
import com.mybatisflex.core.paginate.Page;

import java.util.List;

/**
 * 流程实例Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowInstanceService extends IBaseService<FlowInstance> {

    /**
     * 根据id集合进行查询 行锁
     *
     * @param definitionIds
     * @return
     */
    List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds);

    /**
     * 办理流程
     * @param id
     * @param conditionValue
     * @param message
     * @return
     */
    Object handle(Long id, String conditionValue, String message);

    /**
     * 分页查询代办任务
     * @param pageDomain
     * @param flowInstance
     * @return
     */
    Page<FlowInstance> toDoList(PageDomain pageDomain, FlowInstance flowInstance);

    /**
     * 分页查询已办任务
     * @param pageDomain
     * @param flowInstance
     * @return
     */
    Page<FlowInstance> doneList(PageDomain pageDomain, FlowInstance flowInstance);
}
