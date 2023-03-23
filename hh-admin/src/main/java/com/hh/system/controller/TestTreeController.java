package com.hh.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.hh.common.annotation.Log;
import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.common.enums.BusinessType;
import com.hh.system.domain.TestTree;
import com.hh.system.service.ITestTreeService;
import com.hh.common.utils.poi.ExcelUtil;

/**
 * 测试树Controller
 *
 * @author hh
 * @date 2023-03-23
 */
@RestController
@RequestMapping("/system/tree")
public class TestTreeController extends BaseController<TestTree>
{
    @Resource
    private ITestTreeService testTreeService;

    /**
     * 查询测试树列表
     */
    @PreAuthorize("@ss.hasPermi('system:tree:list')")
    @GetMapping("/list")
    public R<List<TestTree>> list(TestTree testTree)
    {
        List<TestTree> list = testTreeService.selectList(testTree);
        return R.ok(list);
    }

    /**
     * 导出测试树列表
     */
    @PreAuthorize("@ss.hasPermi('system:tree:export')")
    @Log(title = "测试树", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestTree testTree)
    {
        List<TestTree> list = testTreeService.selectList(testTree);
        ExcelUtil<TestTree> util = new ExcelUtil<TestTree>(TestTree.class);
        util.exportExcel(response, list, "测试树数据");
    }

    /**
     * 获取测试树详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:tree:query')")
    @GetMapping(value = "/{id}")
    public R<TestTree> getInfo(@PathVariable("id") Long id)
    {
        return R.ok(testTreeService.selectById(id));
    }

    /**
     * 新增测试树
     */
    @PreAuthorize("@ss.hasPermi('system:tree:add')")
    @Log(title = "测试树", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestTree testTree)
    {
        return toR(testTreeService.insert(testTree));
    }

    /**
     * 修改测试树
     */
    @PreAuthorize("@ss.hasPermi('system:tree:edit')")
    @Log(title = "测试树", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestTree testTree)
    {
        return toR(testTreeService.update(testTree));
    }

    /**
     * 删除测试树
     */
    @PreAuthorize("@ss.hasPermi('system:tree:remove')")
    @Log(title = "测试树", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return toR(testTreeService.deleteByIds(ids));
    }
}
