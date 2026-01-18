package com.aether.service.impl;

import com.aether.mapper.AdminMapper;
import com.aether.pojo.Admin;
import com.aether.pojo.LoginInfo;
import com.aether.service.AdminService;
import com.aether.utils.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class AdminServiceImpl implements AdminService {

    @Autowired
    private AdminMapper adminMapper;

    @Override
    public LoginInfo login(String username, String password) {
        Admin admin = adminMapper.findByAdminname(username);

        if(admin == null) {
            throw new RuntimeException("用户名不存在");
        }
        if(!admin.getPassword().equals(password)) {
            throw new RuntimeException("密码错误");
        }
        if(admin.getStatus() == 0) {
            throw new RuntimeException("账号已被禁用");
        }

        Map<String,Object> dataMap = new HashMap<>();
        dataMap.put("id", admin.getId());
        dataMap.put("username", admin.getUsername());
        dataMap.put("role", "admin");

        // 生成 token
        String token = JwtUtils.generateJwt(dataMap);

        return new LoginInfo(
                admin.getId(),
                admin.getUsername(),
                admin.getName(),
                token,
                "admin"
        );
    }
}
