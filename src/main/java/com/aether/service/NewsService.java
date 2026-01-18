package com.aether.service;

import com.aether.pojo.News;
import com.aether.pojo.PageResult;

import java.util.List;

public interface NewsService {
    void addNews(News news);

    PageResult<News> getNewsList(Integer page, Integer pageSize, Integer categoryId);

    News getById(Integer id);

    void updateNews(News news);

//    void deleteNews(Integer id);

    void deleteByIds(List<Integer> ids);
}
