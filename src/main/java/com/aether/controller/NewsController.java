package com.aether.controller;

import com.aether.pojo.News;
import com.aether.pojo.PageResult;
import com.aether.pojo.Result;
import com.aether.service.NewsService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@CrossOrigin(origins = "http://localhost:5173")
@Slf4j
@RestController
@RequestMapping("/news")
public class NewsController {

    @Autowired
    private NewsService newsService;

    /**
     * 新增新闻
     */
    @PostMapping
    public Result add(@RequestBody News news) {
        log.info("添加新闻 : {}", news);
        newsService.addNews(news);
        return Result.success();
    }

    /**
     * 分页查询所有新闻
     */
    @GetMapping("/list")
    public Result list(@RequestParam(defaultValue = "1") Integer page,
                       @RequestParam(defaultValue = "10") Integer pageSize,
                       @RequestParam(required = false) Integer categoryId) {
        log.info("分页查询新闻: page={}, pageSize={}, categoryId={}", page, pageSize, categoryId);
        PageResult<News> pageResult = newsService.getNewsList(page, pageSize, categoryId);
        return Result.success(pageResult);
    }

    /**
     * 获取单条新闻
     */
    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        log.info("查询新闻详情: id={}", id);
        News news = newsService.getById(id);
        return Result.success(news);
    }

    /**
     * 更新新闻
     */
    @PutMapping
    public Result update(@RequestBody News news) {
        log.info("更新新闻: {}", news);
        newsService.updateNews(news);
        return Result.success();
    }

    /*
    * 批量删除新闻*/
    @DeleteMapping("/{ids}")
    public Result deleteByIds(@PathVariable List<Integer> ids) {
        log.info("批量删除新闻：{}", ids);
        newsService.deleteByIds(ids);
        return Result.success();
    }

//    /**
//     * 删除新闻
//     */
//    @DeleteMapping("/{id}")
//    public Result delete(@PathVariable Integer id) {
//        log.info("删除新闻: id={}", id);
//        newsService.deleteNews(id);
//        return Result.success();
//    }
}
