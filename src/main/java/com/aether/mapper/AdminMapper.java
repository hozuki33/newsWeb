package com.aether.mapper;

import com.aether.pojo.Admin;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AdminMapper {
    Admin findByAdminname(String username);
}
