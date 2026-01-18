package com.aether.service;

import com.aether.pojo.LoginInfo;

public interface AdminService {
    LoginInfo login(String username, String password);
}
