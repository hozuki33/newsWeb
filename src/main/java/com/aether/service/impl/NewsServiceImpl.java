package com.aether.service.impl;

import com.aether.mapper.CommentMapper;
import com.aether.mapper.NewsMapper;
import com.aether.pojo.News;
import com.aether.pojo.PageResult;
import com.aether.service.NewsService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Slf4j
@Service
public class NewsServiceImpl implements NewsService {

    @Autowired
    private NewsMapper newsMapper;

    @Autowired
    private CommentMapper commentMapper;
    @Override
    public void addNews(News news) {
        newsMapper.addNews(news);
    }

    @Override
    public PageResult<News> getNewsList(Integer page, Integer pageSize, Integer categoryId) {
        PageHelper.startPage(page, pageSize);
        List<News> list = newsMapper.list(categoryId);
        PageInfo<News> pageInfo = new PageInfo<>(list);

        return new PageResult<>(
                pageInfo.getTotal(),
                pageInfo.getList()
        );
    }

    @Override
    public News getById(Integer id) {
        return newsMapper.getById(id);
    }

    @Override
    public void updateNews(News news) {
        newsMapper.updateNews(news);
    }

    @Override
    @Transactional
    public void deleteByIds(List<Integer> ids) {

        // 1. 先删除这些新闻下的所有评论
        commentMapper.deleteByNewsIds(ids);

        // 2. 再删除新闻本身
        newsMapper.deleteByIds(ids);
    }

//    @Override
//    public void deleteNews(Integer id) {
//        newsMapper.deleteNews(id);
//    }
}
