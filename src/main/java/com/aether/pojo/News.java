package com.aether.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class News {
    private Integer id;
    private String title;//新闻标题
    private String content;//新闻内容
    private Integer categoryId;//新闻类别1.今日新闻  2.科研活动 3.合作交流 4.通知公告
    private String coverUrl;//封面url
    private String author;//作者
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}