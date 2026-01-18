package com.aether.pojo;

import lombok.Data;

import java.util.Date;

@Data
public class Comment {

    private Integer id;
    private Integer newsId;
    private Integer userId;
    private String content;
    private Date createTime;

    private String nickname;
    private String avatar;
    private String newsTitle;
}
