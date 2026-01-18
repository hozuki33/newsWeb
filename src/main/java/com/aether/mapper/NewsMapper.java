package com.aether.mapper;

import com.aether.pojo.News;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface NewsMapper {

    void addNews(News news);

    List<News> list(Integer categoryId);

    News getById(Integer id);

    void updateNews(News news);

//    void deleteNews(Integer id);

    void deleteByIds(List<Integer> ids);

}
