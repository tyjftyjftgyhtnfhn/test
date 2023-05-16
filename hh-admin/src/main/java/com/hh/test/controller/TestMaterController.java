package com.hh.test.controller;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.log.enums.BusinessType;
import com.hh.mybatisflex.controller.BaseController;
import com.hh.common.core.page.PageDomain;
import com.hh.common.core.domain.R;
import com.hh.common.core.page.TableDataInfo;
import com.hh.test.domain.TestMater;
import com.hh.test.service.ITestMaterService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 主子演示Controller
 *
 * @author hh
 * @date 2023-04-07
 */
@RestController
@RequestMapping("/test/mater")
public class TestMaterController extends BaseController<TestMater>
{
    @Resource
    private ITestMaterService testMaterService;

    @Override
    public ITestMaterService getBaseService()
    {
        return testMaterService;
    }

    /**
     * 分页查询主子演示列表
     */
    @PreAuthorize("@ss.hasPermi('test:mater:list')")
    @GetMapping("/list")
    public TableDataInfo<TestMater> list(PageDomain pageDomain, TestMater testMater)
    {
        return basePage(pageDomain, testMater);
    }

    /**
     * 导出主子演示列表
     */
    @PreAuthorize("@ss.hasPermi('test:mater:export')")
    @Log(title = "主子演示", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestMater testMater)
    {
        try {
            List<TestMater> list = testMaterService.selectList(testMater);
            ExcelUtil<TestMater> util = new ExcelUtil<>(TestMater.class);
            util.exportExcel(response, list, "主子演示数据");
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.export");
            logger.error(msg, e);
            throw new ServiceException(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 获取主子演示详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:mater:query')")
    @GetMapping(value = "/{id}")
    public R<TestMater> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增主子演示
     */
    @PreAuthorize("@ss.hasPermi('test:mater:add')")
    @Log(title = "主子演示", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestMater testMater)
    {
        return baseAdd(testMater);
    }

    /**
     * 修改主子演示
     */
    @PreAuthorize("@ss.hasPermi('test:mater:edit')")
    @Log(title = "主子演示", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestMater testMater)
    {
        return baseEdit(testMater);
    }

    /**
     * 删除主子演示
     */
    @PreAuthorize("@ss.hasPermi('test:mater:remove')")
    @Log(title = "主子演示", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
