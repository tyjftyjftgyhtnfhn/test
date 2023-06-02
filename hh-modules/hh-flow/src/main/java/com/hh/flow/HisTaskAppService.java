package com.hh.flow;

import com.hh.flow.service.IFlowHisTaskService;

/**
 * @author minliuhua
 * @description: 任务历史记录对外提供
 * @date: 2023/3/30 15:24
 */
public interface HisTaskAppService {

    /**
     * 获取任务历史记录服务
     * @return
     */
    public IFlowHisTaskService getService();
}
