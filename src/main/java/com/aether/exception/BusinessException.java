package com.aether.exception;


/*
* 未成功实现，接口接受到的报错是{
    "code": 0,
    "msg": "出错了，请联系管理员",
    "data": null
}*/
// 自定义业务异常（单独创建一个类，比如放在 exception 包下）
public class BusinessException extends RuntimeException {
    // 构造方法，接收错误提示信息
    public BusinessException(String message) {
        super(message); // 把消息传给父类 RuntimeException
    }
}