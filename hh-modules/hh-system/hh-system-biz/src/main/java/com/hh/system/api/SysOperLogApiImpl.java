package com.hh.system.api;

import com.hh.system.api.domain.SysOperLog;
import com.hh.system.service.ISysOperLogServeice;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * 操作日志 对外api实现服务层
 *
 * @author hh
 */
@Service
public class SysOperLogApiImpl implements ISysOperLogApi{

    @Resource
    private ISysOperLogServeice operLogServeice;
    /**
     * 新增操作日志
     *
     * @param operLog 操作日志对象
     */
    @Override
    public void insertOperlog(SysOperLog operLog) {
        operLogServeice.insertOperlog(operLog);
    }

}
