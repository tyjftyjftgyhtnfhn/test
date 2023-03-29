package com.hh.mybatis.controller;

import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.hh.common.constant.HttpStatus;
import com.hh.common.core.domain.AjaxResult;
import com.hh.common.core.domain.BaseEntity;
import com.hh.common.exception.ServiceException;
import com.hh.common.utils.DateUtils;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.common.utils.StringUtils;
import com.hh.common.utils.sql.SqlUtil;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.mybatis.domain.PageDomain;
import com.hh.mybatis.domain.R;
import com.hh.mybatis.domain.TableDataInfo;
import com.hh.mybatis.domain.TableSupport;
import com.hh.mybatis.service.IBaseService;
import com.hh.mybatis.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;

import javax.servlet.http.HttpServletResponse;
import java.beans.PropertyEditorSupport;
import java.util.Date;
import java.util.List;

/**
 * web层通用数据处理
 *
 * @author hh
 */
public class BaseController<T extends BaseEntity>
{
    protected final Logger logger = LoggerFactory.getLogger(this.getClass());

    public IBaseService<T> getBaseService() {
        return null;
    }

    public TableDataInfo<T> basePage(T entity)
    {
        try {
            startPage();
            List<T> list = getBaseService().selectList(entity);
            return getDataTable(list);
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.page");
            logger.error(msg, e);
            return TableDataInfo.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public R<List<T>> baseList(T entity)
    {
        try {
            List<T> list = getBaseService().selectList(entity);
            return R.ok(list);
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.list");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public void baseExport(HttpServletResponse response, T entity, String sheetName)
    {
        try {
            List<T> list = getBaseService().selectList(entity);
            ExcelUtil<T> util = new ExcelUtil<T>((Class<T>) entity.getClass());
            util.exportExcel(response, list, sheetName);
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.export");
            logger.error(msg, e);
            throw new ServiceException(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public R<T> getBaseInfo(Long id)
    {
        try {
            return R.ok(getBaseService().selectById(id));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.detail");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public R baseAdd(T entity)
    {
        try {
            return toR(getBaseService().insert(entity));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.add");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public R baseEit(T entity)
    {
        try {
            return toR(getBaseService().update(entity));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.update");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }

    public R baserRemove(List<Long> ids)
    {
        try {
            return toR(getBaseService().deleteByIds(ids));
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.delete");
            logger.error(msg, e);
            return R.fail(ExceptionUtil.handleMsg(msg, e));
        }
    }


    /**
     * 将前台传递过来的日期格式的字符串，自动转化为Date类型
     */
    @InitBinder
    public void initBinder(WebDataBinder binder)
    {
        // Date 类型转换
        binder.registerCustomEditor(Date.class, new PropertyEditorSupport()
        {
            @Override
            public void setAsText(String text)
            {
                setValue(DateUtils.parseDate(text));
            }
        });
    }

    /**
     * 设置请求分页数据
     */
    protected void startPage()
    {
        PageUtils.startPage();
    }

    /**
     * 设置请求排序数据
     */
    protected void startOrderBy()
    {
        PageDomain pageDomain = TableSupport.buildPageRequest();
        if (StringUtils.isNotEmpty(pageDomain.getOrderBy()))
        {
            String orderBy = SqlUtil.escapeOrderBySql(pageDomain.getOrderBy());
            PageHelper.orderBy(orderBy);
        }
    }

    /**
     * 清理分页的线程变量
     */
    protected void clearPage()
    {
        PageUtils.clearPage();
    }

    /**
     * 响应请求分页数据
     */
    @SuppressWarnings({ "rawtypes", "unchecked" })
    protected <T> TableDataInfo<T> getDataTable(List<T> list)
    {
        TableDataInfo rspData = new TableDataInfo();
        rspData.setCode(HttpStatus.SUCCESS);
        rspData.setMsg("查询成功");
        rspData.setRows(list);
        rspData.setTotal(new PageInfo(list).getTotal());
        return rspData;
    }

    /**
     * 返回成功
     */
    public AjaxResult success()
    {
        return AjaxResult.success();
    }

    /**
     * 返回失败消息
     */
    public AjaxResult error()
    {
        return AjaxResult.error();
    }

    /**
     * 返回成功消息
     */
    public AjaxResult success(String message)
    {
        return AjaxResult.success(message);
    }

    /**
     * 返回成功消息
     */
    public AjaxResult success(Object data)
    {
        return AjaxResult.success(data);
    }

    /**
     * 返回失败消息
     */
    public AjaxResult error(String message)
    {
        return AjaxResult.error(message);
    }

    /**
     * 返回警告消息
     */
    public AjaxResult warn(String message)
    {
        return AjaxResult.warn(message);
    }

    /**
     * 响应返回结果
     *
     * @param rows 影响行数
     * @return 操作结果
     */
    protected AjaxResult toAjax(int rows)
    {
        return rows > 0 ? AjaxResult.success() : AjaxResult.error();
    }

    /**
     * 响应返回结果
     *
     * @param rows 影响行数
     * @return 操作结果
     */
    protected R toR(int rows)
    {
        return rows > 0 ? R.ok() : R.fail();
    }

    /**
     * 响应返回结果
     *
     * @param result 结果
     * @return 操作结果
     */
    protected AjaxResult toAjax(boolean result)
    {
        return result ? success() : error();
    }

    /**
     * 页面跳转
     */
    public String redirect(String url)
    {
        return StringUtils.format("redirect:{}", url);
    }

}
