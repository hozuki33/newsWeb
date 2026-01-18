package com.aether.controller;

import com.aether.config.UploadProperties;
import com.aether.pojo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;

@Slf4j
@RestController
@RequestMapping("/upload")
public class UploadController {

    @Autowired
    private UploadProperties uploadProperties;

    /**
     * 上传图片
     */
    @PostMapping("/image")
    public Result uploadImage(@RequestParam("file") MultipartFile file) throws IOException {

        if (file == null || file.isEmpty()) {
            return Result.error("上传文件不能为空");
        }

        // 校验类型
        String contentType = file.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            return Result.error("只能上传图片文件");
        }

        // 校验大小（5MB）
        if (file.getSize() > 5 * 1024 * 1024) {
            return Result.error("图片大小不能超过 5MB");
        }

        // 确保存储目录存在
        File dir = new File(uploadProperties.getPath());
        if (!dir.exists()) {
            dir.mkdirs();
        }

        // 生成文件名
        String originalFilename = file.getOriginalFilename();
        String suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
        String filename = System.currentTimeMillis() + suffix;

        // 保存文件
        File dest = new File(uploadProperties.getPath() + filename);
        file.transferTo(dest);

        // 拼完整访问 URL（数据库存这个）
        String imageUrl = uploadProperties.getBaseUrl() + "/upload/" + filename;

        log.info("图片上传成功，访问地址：{}", imageUrl);

        return Result.success(imageUrl);
    }
}

