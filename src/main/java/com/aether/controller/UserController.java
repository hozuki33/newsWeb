package com.aether.controller;

import com.aether.pojo.User;
import com.aether.service.UserService;
import com.aether.utils.JwtUtils;
import com.aether.pojo.LoginInfo;
import com.aether.pojo.Result;
import io.jsonwebtoken.Claims;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 用户注册
     */
    @PostMapping("/register")
    public Result register(@RequestBody User user) {
        log.info("用户注册: {}", user.getUsername());
        userService.register(user);
        return Result.success();
    }

    /**
     * 用户登录
     */
    @PostMapping("/login")
    public Result login(@RequestBody User user) {
        log.info("用户登录: {}", user.getUsername());
        LoginInfo loginInfo = userService.login(user.getUsername(), user.getPassword());
        return Result.success(loginInfo);
    }

    /**
     * 获取用户信息
     */
    @GetMapping("/info")
    public Result info(@RequestHeader("Authorization") String token) {
        Claims claims = JwtUtils.parseJwt(token);
        Integer id = (Integer) claims.get("id");
        String username = (String) claims.get("username");

        User user = new User();
        user.setId(id);
        user.setUsername(username);

        return Result.success(user);
    }
    /**
     * 用户管理 - 分页查询
     */
    @GetMapping("/page")
    public Result page(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize,
            String username
    ) {
        log.info("分页查询用户: page={}, pageSize={}, username={}", page, pageSize, username);
        return Result.success(userService.page(page, pageSize, username));
    }

    /**
     * 根据 id 查询用户
     */
    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        log.info("根据id查询用户: {}", id);
        return Result.success(userService.getById(id));
    }

    /**
     * 新增用户（后台）
     */
    @PostMapping
    public Result save(@RequestBody User user) {
        log.info("新增用户: {}", user.getUsername());
        userService.save(user);
        return Result.success();
    }

    /**
     * 修改用户
     */
    @PutMapping
    public Result update(@RequestBody User user) {
        log.info("修改用户: {}", user.getId());
        userService.update(user);
        return Result.success();
    }

    /**
     * 删除用户（单个）
     */
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        log.info("删除用户: {}", id);
        userService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除用户
     */
    @DeleteMapping
    public Result deleteBatch(@RequestParam List<Integer> ids) {
        log.info("批量删除用户: {}", ids);
        userService.deleteByIds(ids);
        return Result.success();
    }
}
