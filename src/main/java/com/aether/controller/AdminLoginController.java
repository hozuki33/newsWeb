package com.aether.controller;

import com.aether.pojo.Admin;
import com.aether.utils.JwtUtils;
import com.aether.pojo.LoginInfo;
import com.aether.pojo.Result;
import com.aether.service.AdminService;
import io.jsonwebtoken.Claims;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/admin")
public class AdminLoginController {

    @Autowired
    private AdminService adminService;

    @PostMapping("/login")
    public Result login(@RequestBody Admin admin) {
        log.info("管理员登录: {}", admin);
        LoginInfo loginInfo = adminService.login(admin.getUsername(), admin.getPassword());
        return Result.success(loginInfo);
    }

    @GetMapping("/info")
    public Result info(@RequestHeader("Token") String token) {
        log.info("获取管理员信息, token={}", token);

        // 解析 token
        Claims claims = JwtUtils.parseJwt(token);
        Integer id = (Integer) claims.get("id");
        String username = (String) claims.get("username");

        // 返回与 login 格式一致的数据
        // 前端需要至少 {name, role}
        Admin admin = new Admin();
        admin.setId(id);
        admin.setUsername(username);
        admin.setName("管理员"); // 数据库真实姓名
        admin.setRole("admin");  // 固定

        return Result.success(admin);
    }
}
