package com.aether.service.impl;

import com.aether.mapper.NewsCategoryMapper;
import com.aether.pojo.NewsCategory;
import com.aether.service.NewsCategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NewsCategoryServiceImpl implements NewsCategoryService {

    @Autowired
    private NewsCategoryMapper categoryMapper;

    @Override
    public void add(NewsCategory category) {
        categoryMapper.insert(category);
    }

    @Override
    public List<NewsCategory> getAll() {
        return categoryMapper.findAll();
    }

    @Override
    public NewsCategory getById(Integer id) {
        return categoryMapper.findById(id);
    }

    @Override
    public void update(NewsCategory category) {
        categoryMapper.update(category);
    }

    @Override
    public void delete(Integer id) {
        int count = categoryMapper.countNewsByCategoryId(id);
        if (count > 0) {
            throw new RuntimeException("删除失败：该分类下存在新闻，无法删除。");
        }
        categoryMapper.deleteById(id);
    }

    @Override
    public Integer countNewsByCategoryId(Integer categoryId) {
        return categoryMapper.countNewsByCategoryId(categoryId);
    }
}
