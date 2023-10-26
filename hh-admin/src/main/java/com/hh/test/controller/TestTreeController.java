package com.hh.test.controller;

import java.util.List;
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
import com.hh.log.annotaion.Log;
import com.hh.common.core.controller.BaseController;
import com.hh.common.core.domain.R;
import com.hh.log.enums.BusinessType;
import com.hh.mybatis.domain.QueryParam;
import com.hh.test.domain.TestTree;
import com.hh.test.service.ITestTreeService;

/**
 * 测试树Controller
 *
 * @author hh
 * @date 2023-10-26
 */
@Validated
@RestController
@RequestMapping("/test/tree")
public class TestTreeController extends BaseController<TestTree>
{
    @Resource
    private ITestTreeService testTreeService;

    /**
     * 分页查询测试树列表
     */
    @PreAuthorize("@ss.hasPermi('test:tree:list')")
    @GetMapping("/list")
    public R<List<TestTree>> list(TestTree testTree) {
        return R.ok(testTreeService.selectList(testTree));
    }


    /**
     * 获取测试树详细信息
     */
    @PreAuthorize("@ss.hasPermi('test:tree:query')")
    @GetMapping(value = "/{id}")
    public R<TestTree> getInfo(@PathVariable("id") Long id) {
        return R.ok(testTreeService.selectById(id));
    }

    /**
     * 新增测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:add')")
    @Log(title = "测试树", businessType = BusinessType.INSERT)
    @PostMapping
    public R<Void> add(@Validated @RequestBody TestTree testTree) {
        return toR(testTreeService.insert(testTree));
    }

    /**
     * 修改测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:edit')")
    @Log(title = "测试树", businessType = BusinessType.UPDATE)
    @PutMapping
    public R<Void> edit(@Validated @RequestBody TestTree testTree) {
        return toR(testTreeService.update(testTree));
    }

    /**
     * 删除测试树
     */
    @PreAuthorize("@ss.hasPermi('test:tree:remove')")
    @Log(title = "测试树", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toR(testTreeService.deleteByIds(ids));
    }


}
