package com.hh.flow.webService;

import com.hh.flow.NodeAppService;
import com.hh.flow.service.IFlowNodeService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * @author minliuhua
 * @description: 任务历史记录对外提供
 * @date: 2023/3/30 15:24
 */
@Service
public class NodeAppServiceImpl implements NodeAppService {

    @Resource
    private IFlowNodeService flowNodeService;
    public IFlowNodeService getService(){
        return flowNodeService;
    }
}
