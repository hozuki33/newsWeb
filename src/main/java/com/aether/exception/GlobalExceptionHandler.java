package com.aether.exception;


import com.aether.pojo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;


@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    /**
     * 处理业务异常
     */
    @ExceptionHandler(BusinessException.class)
    public Result handleBusinessException(BusinessException e) {
        log.error("业务异常：{}", e.getMessage());
        return Result.error(e.getMessage());
    }

    /**
     * 处理数据库唯一约束异常
     * 例如：Duplicate entry '今日要闻' for key 'unique_name'
     */
    @ExceptionHandler(DuplicateKeyException.class)
    public Result handleDuplicateKeyException(DuplicateKeyException e) {
        log.error("数据库唯一约束异常: {}", e.getMessage());

        String msg = e.getMessage();

        // 提取 Duplicate entry 'xxx' 字段
        String userInput = "未知内容";
        try {
            int start = msg.indexOf("Duplicate entry '");
            if (start >= 0) {
                start += "Duplicate entry '".length();
                int end = msg.indexOf("'", start);
                userInput = msg.substring(start, end);
            }
        } catch (Exception ignore) {}

        return Result.error(userInput + " 已存在");
    }


    /**
     * 捕获所有未处理异常
     */
    @ExceptionHandler(Exception.class)
    public Result handleOtherException(Exception e) {
        log.error("未处理异常", e);
        return Result.error("系统异常，请联系管理员");
    }
}
