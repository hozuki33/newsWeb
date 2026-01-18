package com.aether.service;

import com.aether.pojo.Comment;
import com.aether.pojo.PageResult;

import java.util.List;

public interface CommentService {

    void add(Comment comment);

    List<Comment> listByNewsId(Integer newsId);

    void delete(Integer commentId, Integer userId);

    PageResult<Comment> getCommentList(Integer page, Integer pageSize, Integer newsId);

    void deleteByIds(List<Integer> ids);
}
