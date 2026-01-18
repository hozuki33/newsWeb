package com.aether.interceptor;

import com.aether.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Slf4j
@Component
public class JwtInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler) throws Exception {

        // 1. 从请求头获取 token
        String token = request.getHeader("token");

        if (token == null || token.isEmpty()) {
            log.warn("未携带 token，拦截请求: {}", request.getRequestURI());
            response.setStatus(401);
            return false;
        }

        try {
            // 2. 解析 token
            Claims claims = JwtUtils.parseJwt(token);

            // 可选：打印调试
            log.info("JWT 校验通过，用户ID={}, role={}",
                    claims.get("id"),
                    claims.get("role"));

            // 3. 放行
            return true;

        } catch (Exception e) {
            log.error("JWT 校验失败: {}", e.getMessage());
            response.setStatus(401);
            return false;
        }
    }
}
