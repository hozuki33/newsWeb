package com.aether.service.impl;

import com.aether.mapper.CommentMapper;
import com.aether.mapper.NewsMapper;
import com.aether.pojo.Comment;
import com.aether.pojo.PageResult;
import com.aether.service.CommentService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CommentServiceImpl implements CommentService {

    @Autowired
    private CommentMapper commentMapper;
    @Autowired
    private NewsMapper newsMapper;

    @Override
    public void add(Comment comment) {
        if (newsMapper.getById(comment.getNewsId()) == null) {
            throw new RuntimeException("新闻不存在");
        }

        commentMapper.insert(comment);
    }

    @Override
    public List<Comment> listByNewsId(Integer newsId) {
        return commentMapper.listByNewsId(newsId);
    }

    @Override
    public void delete(Integer commentId, Integer userId) {
        Comment comment = commentMapper.findById(commentId);
        if (comment == null) {
            throw new RuntimeException("评论不存在");
        }
        if (!comment.getUserId().equals(userId)) {
            throw new RuntimeException("无权限删除该评论");
        }
        commentMapper.deleteById(commentId);
    }


    @Override
    public PageResult<Comment> getCommentList(Integer page, Integer pageSize, Integer newsId) {

        PageHelper.startPage(page, pageSize);
        List<Comment> list = commentMapper.list(newsId);
        PageInfo<Comment> pageInfo = new PageInfo<>(list);

        return new PageResult<>(
                pageInfo.getTotal(),
                pageInfo.getList()
        );
    }

    @Override
    public void deleteByIds(List<Integer> ids) {
        commentMapper.deleteByIds(ids);
    }

}
