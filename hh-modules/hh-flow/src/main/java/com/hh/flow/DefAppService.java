package com.hh.flow;

import com.hh.flow.service.IFlowDefinitionService;

/**
 * @author minliuhua
 * @description: 流程定义对外提供
 * @date: 2023/3/30 15:24
 */
public interface DefAppService {

    /**
     * 获取流程定义服务
     * @return
     */
    public IFlowDefinitionService getService();

    /**
     * 部署新的流程定义
     * @throws Exception
     */
    public void deployFlow() throws Exception;

}
