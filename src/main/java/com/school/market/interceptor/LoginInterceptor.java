package com.school.market.interceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 * 登录拦截器
 * 拦截未登录用户访问需要登录的页面
 */
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {
        // 获取Session
        HttpSession session = request.getSession();

        // 判断Session中是否有用户信息
        Object user = session.getAttribute("currentUser");

        if (user != null) {
            // 已登录，放行
            return true;
        } else {
            // 未登录，重定向到欢迎页
            response.sendRedirect(request.getContextPath() + "/welcome");
            return false;
        }
    }

}
