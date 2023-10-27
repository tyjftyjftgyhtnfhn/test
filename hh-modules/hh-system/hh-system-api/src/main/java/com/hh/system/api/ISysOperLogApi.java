package com.hh.system.api;

import com.hh.system.api.domain.SysOperLog;

/**
 * 操作日志 对外api服务层
 *
 * @author hh
 */
public interface ISysOperLogApi {
    /**
     * 新增操作日志
     *
     * @param operLog 操作日志对象
     */
    public void insertOperlog(SysOperLog operLog);

}
