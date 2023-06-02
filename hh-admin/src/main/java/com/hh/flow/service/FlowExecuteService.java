package com.hh.flow.service;

/**
 * @description:  流程实例service
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */
public interface FlowExecuteService {
    /**
     * 办理
     * @param id
     * @param conditionValue
     * @param message
     * @return
     */
    Boolean handle(Long id, String conditionValue, String message);
}
