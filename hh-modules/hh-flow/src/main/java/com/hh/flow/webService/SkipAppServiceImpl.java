package com.hh.flow.webService;

import com.hh.flow.SkipAppService;
import com.hh.flow.service.IFlowSkipService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * @author minliuhua
 * @description: 流程跳转对外提供
 * @date: 2023/3/30 15:24
 */
@Service
public class SkipAppServiceImpl implements SkipAppService {

    @Resource
    private IFlowSkipService skipService;

    @Override
    public IFlowSkipService getService() {
        return skipService;
    }

}
