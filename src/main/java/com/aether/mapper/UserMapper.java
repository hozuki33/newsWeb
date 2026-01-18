package com.aether.mapper;

import com.aether.pojo.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserMapper {

    // 登录时用
    User findByUsername(String username);

    // 注册：检查用户名
    int countByUsername(String username);

    // 注册：插入用户
    void insert(User user);

    List<User> selectAll(@Param("username") String username);

    User getById(Integer id);

    void update(User user);

    void deleteById(Integer id);

    void deleteByIds(@Param("ids") List<Integer> ids);

}

