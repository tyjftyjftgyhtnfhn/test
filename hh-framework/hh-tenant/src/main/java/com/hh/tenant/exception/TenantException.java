package com.hh.tenant.exception;

import com.hh.common.exception.base.BaseException;

/**
 * 租户异常类
 *
 * @author hh
 */
public class TenantException extends BaseException {

    private static final long serialVersionUID = 1L;

    public TenantException(String code, Object... args) {
        super("tenant", code, args, null);
    }
}
