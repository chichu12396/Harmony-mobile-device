package com.study.config;

import com.study.interceptor.TokenInterceptor;
import com.study.utils.JwtUtil;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    private final JwtUtil jwtUtil;

    public WebConfig(JwtUtil jwtUtil) {
        this.jwtUtil = jwtUtil;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(new TokenInterceptor(jwtUtil))
                .addPathPatterns("/**")
                .excludePathPatterns(
                        // 👇 1. 补齐 /api 前缀
                        "/api/user/login",
                        "/api/user/register",
                        
                        // 👇 2. 放行首页和列表页需要的所有公共查询接口
                        "/api/event/**",    // 允许拉取演出列表、详情
                        "/api/venue/**",    // 允许拉取城市、场馆、品牌列表
                        "/api/session/**",  // 允许拉取电影排期场次
                        
                        // Swagger 接口文档放行
                        "/swagger-ui/**",
                        "/v3/**"
                );
    }
    
    @Override
    public void addCorsMappings(org.springframework.web.servlet.config.annotation.CorsRegistry registry) {
        registry.addMapping("/**")
                .allowedOriginPatterns("*")
                .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
                .allowCredentials(true)
                .maxAge(3600);
    }
}