package com.aether.controller;

import com.aether.pojo.NewsCategory;
import com.aether.pojo.Result;
import com.aether.service.NewsCategoryService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/category")
public class NewsCategoryController {

    @Autowired
    private NewsCategoryService categoryService;

    @PostMapping
    public Result add(@RequestBody NewsCategory category) {
        log.info("新增分类: {}", category);
        categoryService.add(category);
        return Result.success();
    }

    @GetMapping("/list")
    public Result list() {
        log.info("查询全部分类");
        List<NewsCategory> list = categoryService.getAll();
        return Result.success(list);
    }

    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        log.info("根据 id 查询分类: {}", id);
        NewsCategory cat = categoryService.getById(id);
        return Result.success(cat);
    }

    @PutMapping
    public Result update(@RequestBody NewsCategory category) {
        log.info("修改分类: {}", category);
        categoryService.update(category);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        log.info("删除分类: {}", id);
        try {
            categoryService.delete(id);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }
    /**
     * 根据分类 id 查询该分类下新闻数量
     */
    @GetMapping("/count")
    public Result countByCategoryId(@RequestParam Integer categoryId) {
        log.info("查询分类下新闻数量: categoryId={}", categoryId);
        Integer count = categoryService.countNewsByCategoryId(categoryId);
        return Result.success(count);
    }

}
