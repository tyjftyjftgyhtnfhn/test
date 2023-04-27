package com.hh.test.service;

import com.hh.mybatis.service.IBaseService;
import com.hh.test.domain.TestLeave;

/**
 * OA 请假申请Service接口
 *
 * @author hh
 * @date 2023-04-07
 */
public interface ITestLeaveService extends IBaseService<TestLeave, Long>
{

    /**
     * 提交审批
     * @param id
     * @return
     */
    boolean approve(Long id);
}
