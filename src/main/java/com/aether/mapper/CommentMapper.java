package com.aether.mapper;

import com.aether.pojo.Comment;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CommentMapper {

    void insert(Comment comment);

    List<Comment> listByNewsId(@Param("newsId") Integer newsId);

    Comment findById(@Param("id") Integer id);

    void deleteById(@Param("id") Integer id);

    List<Comment> list(Integer newsId);

    void deleteByIds(List<Integer> ids);

    void deleteByNewsIds(List<Integer> ids);

    void deleteByUserIds( List<Integer> userIds);

}
