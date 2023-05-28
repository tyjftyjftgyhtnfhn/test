package com.hh.test.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import javax.annotation.Resource;

import com.hh.common.exception.ServiceException;
import com.hh.common.utils.ExceptionUtil;
import com.hh.common.utils.MessageUtils;
import org.springframework.security.access.prepost.PreAuthorize;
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
import com.hh.mybatisflex.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.test.domain.TestTree;
import com.hh.test.service.ITestTreeService;

/**
 * 测试树Controller
 *
 * @author hh
 * @date 2023-04-07
 */
@RestController
@RequestMapping("/test/tree")
public class TestTreeController extends BaseController<TestTree>
{
    @Resource
    private ITestTreeService testTreeService;

    @Override
    public ITestTreeService getBaseService()
    {
        return testTreeService;
    }

    /**
     * 分页查询测试树列表
     */
    @PreAuthorize("@ss.hasPermi('test:tree:list')")
    @GetMapping("/list")
    public R<List<TestTree>> list(TestTree testTree)
    {
        return baseList(testTree);
    }

    /**
     * 导出测试树列表
     */
    @PreAuthorize("@ss.hasPermi('test:tree:export')")
    @Log(title = "测试树", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TestTree testTree)
    {
        try {
            List<TestTree> list = testTreeService.selectList(testTree);
            ExcelUtil<TestTree> util = new ExcelUtil<>(TestTree.class);
            util.exportExcel(response, list, "测试树数据");
        } catch (Exception e) {
            String msg = MessageUtils.message("controller.export");
            logger.error(msg, e);
            throw new ServiceException(ExceptionUtil.handleMsg(msg, e));
        }
    }

    /**
     * 获取测试树详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:tree:query')")
    @GetMapping(value = "/{id}")
    public R<TestTree> getInfo(@PathVariable("id") Long id)
    {
        return getBaseInfo(id);
    }

    /**
     * 新增测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:add')")
    @Log(title = "测试树", businessType = BusinessType.INSERT)
    @PostMapping
    public R add(@RequestBody TestTree testTree)
    {
        return baseAdd(testTree);
    }

    /**
     * 修改测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:edit')")
    @Log(title = "测试树", businessType = BusinessType.UPDATE)
    @PutMapping
    public R edit(@RequestBody TestTree testTree)
    {
        return baseEdit(testTree);
    }

    /**
     * 删除测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:remove')")
    @Log(title = "测试树", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R remove(@PathVariable List<Long> ids)
    {
        return baserRemove(ids);
    }
}
