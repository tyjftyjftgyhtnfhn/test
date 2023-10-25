package com.hh.test.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.hh.excel.poi.utils.ExcelUtil;
import com.hh.log.annotaion.Log;
import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.mybatis.domain.QueryParam;
import com.hh.test.domain.TestCommon;
import com.hh.test.service.ITestCommonService;
import com.hh.common.core.page.TableDataInfo;

/**
 * 常规演示Controller
 *
 * @author hh
 * @date 2023-10-25
 */
@Validated
@RestController
@RequestMapping("/test/common")
public class TestCommonController extends BaseController<TestCommon>
{
    @Resource
    private ITestCommonService testCommonService;

    /**
     * 分页查询常规演示列表
     */
    @PreAuthorize("@ss.hasPermi('test:common:list')")
    @GetMapping("/list")
    public TableDataInfo<TestCommon> list(QueryParam queryParam, TestCommon testCommon) {
        return testCommonService.selectPage(queryParam, testCommon);
    }

    /**
     * 导出常规演示列表
     */
    @PreAuthorize("@ss.hasPermi('test:common:export')")
    @Log(title = "常规演示", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestCommon testCommon) {
        List<TestCommon> list = testCommonService.selectList(testCommon);
        ExcelUtil<TestCommon> util = new ExcelUtil<>(TestCommon.class);
        util.exportExcel(response, list, "常规演示数据");
    }

    /**
     * 获取常规演示详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:common:query')")
    @GetMapping(value = "/{id}")
    public R<TestCommon> getInfo(@PathVariable("id") Long id) {
        return R.ok(testCommonService.selectById(id));
    }

    /**
     * 新增常规演示
     */
    @PreAuthorize("@ss.hasPermi('test:common:add')")
    @Log(title = "常规演示", businessType = BusinessType.INSERT)
    @PostMapping
    public R<Void> add(@Validated @RequestBody TestCommon testCommon) {
        return toR(testCommonService.insert(testCommon));
    }

    /**
     * 修改常规演示
     */
    @PreAuthorize("@ss.hasPermi('test:common:edit')")
    @Log(title = "常规演示", businessType = BusinessType.UPDATE)
    @PutMapping
    public R<Void> edit(@Validated @RequestBody TestCommon testCommon) {
        return toR(testCommonService.update(testCommon));
    }

    /**
     * 删除常规演示
     */
    @PreAuthorize("@ss.hasPermi('test:common:remove')")
    @Log(title = "常规演示", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toR(testCommonService.deleteByIds(ids));
    }


}
