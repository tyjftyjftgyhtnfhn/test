package com.hh.common.utils;

import com.github.pagehelper.util.StringUtil;
import com.hh.common.exception.ServiceException;
import org.apache.commons.lang3.exception.ExceptionUtils;

import java.io.PrintWriter;
import java.io.StringWriter;

/**
 * 错误信息处理类。
 *
 * @author hh
 */
public class ExceptionUtil
{
    /**
     * 获取exception的详细错误信息。
     */
    public static String getExceptionMessage(Throwable e)
    {
        StringWriter sw = new StringWriter();
        e.printStackTrace(new PrintWriter(sw, true));
        return sw.toString();
    }

    public static String getRootErrorMessage(Exception e)
    {
        Throwable root = ExceptionUtils.getRootCause(e);
        root = (root == null ? e : root);
        if (root == null)
        {
            return "";
        }
        String msg = root.getMessage();
        if (msg == null)
        {
            return "null";
        }
        return StringUtils.defaultString(msg);
    }

    /**
     * 处理消息是否显示中文
     */
    public static String handleMsg(String msg, Exception e)
    {
        if (e instanceof ServiceException)
        {
            if (StringUtil.isEmpty(msg))
            {
                return e.getMessage();
            }
            else
            {
                return msg + "：" + e.getMessage();
            }
        }
        return msg;
    }
}
