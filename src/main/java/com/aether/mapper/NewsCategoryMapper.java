package com.aether.mapper;

import com.aether.pojo.NewsCategory;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface NewsCategoryMapper {

    int insert(NewsCategory category);

    List<NewsCategory> findAll();

    NewsCategory findById(Integer id);

    int update(NewsCategory category);

    int deleteById(Integer id);

    int countNewsByCategoryId(Integer categoryId);
}
