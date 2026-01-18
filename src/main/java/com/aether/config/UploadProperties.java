package com.aether.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Data
@Component
@ConfigurationProperties(prefix = "app.upload")
public class UploadProperties {

    /**
     * 对外访问基础地址
     * 如：http://localhost:8080
     */
    private String baseUrl;

    /**
     * 本地存储路径
     * 如：D:/vscode/webNewsUpload/covers/
     */
    private String path;
}
