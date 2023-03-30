package com.hh.common.utils;

import com.github.pagehelper.util.StringUtil;
import com.hh.common.exception.ServiceException;

import java.util.Collection;

/**
 * @author minliuhua
 * @description: Assert类
 * @date: 2023/3/30 14:05
 */
public class CommonAssert {
    public static void notNull(Object obj, String errorMsg) {
        notNull(obj, errorMsg, true);
    }

    public static void notNull(Object obj, String errorMsg, boolean needLog) {
        if (obj == null) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void notBlank(String obj, String errorMsg) {
        notBlank(obj, errorMsg, true);
    }

    public static void notBlank(String obj, String errorMsg, boolean needLog) {
        if (StringUtil.isEmpty(obj)) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isTrue(boolean obj, String errorMsg) {
        isTrue(obj, errorMsg, true);
    }

    public static void isTrue(boolean obj, String errorMsg, boolean needLog) {
        if (!obj) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void isFalse(boolean obj, String errorMsg) {
        isFalse(obj, errorMsg, true);
    }

    public static void isFalse(boolean obj, String errorMsg, boolean needLog) {
        if (obj) {
            throw new ServiceException(errorMsg);
        }
    }

    public static void notEmpty(Collection<?> obj, String errorMsg) {
        notEmpty(obj, errorMsg, true);
    }

    public static void notEmpty(Collection<?> obj, String errorMsg, boolean needLog) {
        if ((obj == null) || (obj.isEmpty())) {
            throw new ServiceException(errorMsg);
        }
    }
}
