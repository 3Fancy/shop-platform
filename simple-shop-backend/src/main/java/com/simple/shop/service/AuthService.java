package com.simple.shop.service;

import com.simple.shop.domain.dto.LoginRequest;
import com.simple.shop.domain.vo.LoginVO;

/**
 * 用户认证服务。
 */
public interface AuthService {

    /**
     * 用户登录。
     *
     * @param request 登录请求
     * @return 登录结果
     */
    LoginVO login(LoginRequest request);
}
