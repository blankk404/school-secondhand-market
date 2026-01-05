<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 系统默认启动页重定向到欢迎页
    response.sendRedirect(request.getContextPath() + "/welcome");
%>