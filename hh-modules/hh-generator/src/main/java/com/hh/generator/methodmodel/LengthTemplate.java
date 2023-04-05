package com.hh.generator.methodmodel;

import com.hh.common.utils.StringUtils;
import com.hh.generator.constant.GenConstants;
import com.hh.generator.util.GenUtils;
import freemarker.template.TemplateMethodModelEx;
import lombok.extern.slf4j.Slf4j;

import java.util.List;

/**
 * @description:  获取长度
 * @author minliuhua
 * @date: 2023/4/5 17:22
 */
@Slf4j
public class LengthTemplate implements TemplateMethodModelEx
{
	/**
	 * 获取字符串或者精度长度
	 */
	@Override
	public Object exec(List args)
	{
		String columnType = args.get(0).toString();
		String dataType = GenUtils.getDbType(columnType);
		if (GenUtils.arraysContains(GenConstants.COLUMNTYPE_STR, dataType) || GenUtils.arraysContains(GenConstants.COLUMNTYPE_TEXT, dataType))
		{
			Integer columnLength = GenUtils.getColumnLength(columnType);
			return String.valueOf(columnLength);
		} else if (GenUtils.arraysContains(GenConstants.COLUMNTYPE_NUMBER, dataType))
		{
			String[] str = StringUtils.split(StringUtils.substringBetween(columnType, "(", ")"), ",");
			if (str != null && str.length == 2 && Integer.parseInt(str[1]) > 0)
			{
				return String.valueOf(str.length);
			}
		}
		return null;
	}

}
