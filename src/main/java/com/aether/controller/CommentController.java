package com.aether.controller;

import com.aether.pojo.Comment;
import com.aether.pojo.PageResult;
import com.aether.service.CommentService;
import com.aether.utils.JwtUtils;
import com.aether.pojo.Result;
import io.jsonwebtoken.Claims;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletRequest;

import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/comment")
public class CommentController {

    @Autowired
    private CommentService commentService;

    /**
     * 新增评论（需要登录）
     */
    @PostMapping
    public Result add(@RequestBody Comment comment, @RequestHeader("token") String token) {
        log.info("新增评论{}", comment );
        Claims claims = JwtUtils.parseJwt(token);
        Integer userId = (Integer) claims.get("id");

        comment.setUserId(userId);
        commentService.add(comment);

        return Result.success();
    }

    /**
     * 查询新闻评论列表（不需要登录）
     */
//    @GetMapping("/list")
//    public Result list(@RequestParam Integer newsId) {
//        log.info("查询评论列表{}", newsId );
//        List<Comment> list = commentService.listByNewsId(newsId);
//        return Result.success(list);
//    }

    /**
     * 删除评论（需要登录）
     */
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id, @RequestHeader("token") String token) {

        Claims claims = JwtUtils.parseJwt(token);
        Integer userId = (Integer) claims.get("id");
        log.info("删除评论，评论id,userId：{}{}",id, userId );

        commentService.delete(id, userId);
        return Result.success();
    }

    /**
     * 评论分页查询
     */

    @GetMapping("/list")
    public Result list(@RequestParam(defaultValue = "1") Integer page,
                       @RequestParam(defaultValue = "10") Integer pageSize,
                       @RequestParam(required = false) Integer newsId) {

        log.info("分页查询评论: page={}, pageSize={}, newsId={}", page, pageSize, newsId);
        PageResult<Comment> pageResult = commentService.getCommentList(page, pageSize, newsId);
        return Result.success(pageResult);
    }

    /*
     * 批量删除评论
     * */
    @DeleteMapping("admin/{ids}")
    public Result deleteByIds(@PathVariable List<Integer> ids, @RequestHeader("token") String token) {
        log.info("批量删除评论：{}", ids);
        Claims claims = JwtUtils.parseJwt(token);
        String role = (String) claims.get("role");

        if (!"admin".equals(role)) {
            return Result.error("无权限");
        }

        commentService.deleteByIds(ids);
        return Result.success();
    }

}
