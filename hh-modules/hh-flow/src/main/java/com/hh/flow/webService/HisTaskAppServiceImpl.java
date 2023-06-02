package com.hh.flow.webService;

import com.hh.flow.HisTaskAppService;
import com.hh.flow.service.IFlowHisTaskService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * @author minliuhua
 * @description: 任务历史记录对外提供
 * @date: 2023/3/30 15:24
 */
@Service
public class HisTaskAppServiceImpl implements HisTaskAppService {
    @Resource
    private IFlowHisTaskService hisTaskService;

    @Override
    public IFlowHisTaskService getService(){
        return hisTaskService;
    }
}
