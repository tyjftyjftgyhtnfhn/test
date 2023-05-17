package com.hh.flow.utils;

import cn.hutool.core.util.IdUtil;

/**
 * @description:  唯一id
 * @author minliuhua
 * @date: 2023/5/17 23:08
 */
public class IdUtils {

	public static Long nextId()
	{
		return IdUtil.getSnowflake(1, 1).nextId();
	}
}
