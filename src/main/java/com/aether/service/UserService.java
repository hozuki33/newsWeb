package com.aether.service;

import com.aether.pojo.LoginInfo;
import com.aether.pojo.User;

import java.util.List;

public interface UserService {

    void register(User user);

    LoginInfo login(String username, String password);

    Object page(Integer page, Integer pageSize, String username);

    User getById(Integer id);

    void save(User user);

    void update(User user);

    void deleteById(Integer id);

    void deleteByIds(List<Integer> ids);
}

