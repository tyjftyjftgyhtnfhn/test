package com.hh.flow;

import com.hh.flow.domain.entity.FlowDefinition;
import com.hh.flow.service.IFlowDefinitionService;

import java.io.InputStream;

/**
 * @author minliuhua
 * @description: 流程定义对外提供
 * @date: 2023/3/30 15:24
 */
public interface DefAppService {

    /**
     * 查询流程定义所以信息
     * @param id
     * @return
     */
    FlowDefinition getAllDataDefinition(Long id);

    /**
     * 获取流程定义服务
     * @return
     */
    public IFlowDefinitionService getService();

    /**
     * 部署新的流程定义
     * @param is
     * @throws Exception
     */
    public void deployFlow(InputStream is) throws Exception;
}
