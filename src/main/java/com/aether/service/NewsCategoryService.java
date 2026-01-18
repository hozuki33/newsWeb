package com.aether.service;

import com.aether.pojo.NewsCategory;

import java.util.List;

public interface NewsCategoryService {

    void add(NewsCategory category);

    List<NewsCategory> getAll();

    NewsCategory getById(Integer id);

    void update(NewsCategory category);

    void delete(Integer id);

    Integer countNewsByCategoryId(Integer categoryId);
}
