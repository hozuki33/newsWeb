package com.aether.service.impl;

import com.aether.mapper.CommentMapper;
import com.aether.mapper.UserMapper;
import com.aether.pojo.LoginInfo;
import com.aether.pojo.User;
import com.aether.service.UserService;
import com.aether.utils.JwtUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private CommentMapper commentMapper;

    @Override
    public LoginInfo login(String username, String password) {
        User user = userMapper.findByUsername(username);

        if (user == null || !user.getPassword().equals(password)) {
            throw new RuntimeException("用户名或密码错误");
        }

        String token = JwtUtils.generateJwt(
                user.getId(),
                user.getUsername(),
                "user"   // 关键：角色标识
        );

        LoginInfo info = new LoginInfo();
        info.setToken(token);
        info.setName(user.getNickname());
        info.setRole("user");

        return info;
    }

    @Transactional
    @Override
    public void register(User user) {

        // 用户名是否存在
        int count = userMapper.countByUsername(user.getUsername());
        if (count > 0) {
            throw new RuntimeException("用户名已存在");
        }

        userMapper.insert(user);
    }

    @Override
    public Object page(Integer page, Integer pageSize, String username) {
        PageHelper.startPage(page, pageSize);
        List<User> list = userMapper.selectAll(username);
        return new PageInfo<>(list);
    }

    @Override
    public User getById(Integer id) {
        return userMapper.getById(id);
    }

    @Override
    public void save(User user) {
        userMapper.insert(user);
    }

    @Override
    public void update(User user) {
        userMapper.update(user);
    }

    @Transactional
    @Override
    public void deleteById(Integer id) {
        commentMapper.deleteByUserIds(Collections.singletonList(id));

        userMapper.deleteById(id);

    }

    @Override
    @Transactional
    public void deleteByIds(List<Integer> ids) {

        // 1. 先删用户评论
        commentMapper.deleteByUserIds(ids);

        // 2. 再删用户
        userMapper.deleteByIds(ids);
    }
}
