package com.hh.common.utils;

import com.github.pagehelper.util.StringUtil;
import com.hh.common.exception.ServiceException;

import java.util.Collection;

/**
 * @author minliuhua
 * @description: Assert类
 * @date: 2023/3/30 14:05
 */
public class AssertUtil {
    private AssertUtil (){

    }

    public static void isNull(Object obj, String errorMsg) {
        if (obj == null) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isNotNull(Object obj, String errorMsg) {
        if (obj != null) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isBlank(String obj, String errorMsg) {
        if (StringUtil.isEmpty(obj)) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isNotBlank(String obj, String errorMsg) {
        if (StringUtil.isNotEmpty(obj)) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isFalse(boolean obj, String errorMsg) {
        if (!obj) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isTrue(boolean obj, String errorMsg) {
        if (obj) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void notEmpty(Collection<?> obj, String errorMsg) {
        if ((obj == null) || (obj.isEmpty())) {
            throw new ServiceException(errorMsg);
        }
    }
}
