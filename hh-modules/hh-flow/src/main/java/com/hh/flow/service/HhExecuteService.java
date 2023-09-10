package com.hh.flow.service;

/**
 * @description:  流程实例service
 * @author minliuhua
 * @date: 2023/5/29 13:09
 */
public interface HhExecuteService {

    /**
     * 办理
     * @param id
     * @param skipType
     * @param message
     * @return
     */
    Boolean handle(Long id, String skipType, String message);

}
