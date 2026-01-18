package com.aether.config;

import com.aether.interceptor.JwtInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Autowired
    private JwtInterceptor jwtInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {

        registry.addInterceptor(jwtInterceptor)
                .addPathPatterns("/**") // 默认拦截所有
                .excludePathPatterns(
                        "/user/login",
                        "/user/register",

                        "/admin/login",

                        "/news/**",
                        "/category/**",
                        "/comment/list",

                        "/upload/**",   // 图片
                        "/error"
                );
    }
}
