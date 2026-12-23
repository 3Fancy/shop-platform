package com.simple.shop;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 简易商城后端启动类。
 */
@SpringBootApplication
public class SimpleShopApplication {

    /**
     * 启动 Spring Boot 应用。
     *
     * @param args 命令行参数
     */
    public static void main(String[] args) {
        SpringApplication.run(SimpleShopApplication.class, args);
    }
}
