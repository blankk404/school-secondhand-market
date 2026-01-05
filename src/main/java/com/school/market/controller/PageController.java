package com.school.market.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * 页面跳转Controller
 * 处理各个页面的跳转逻辑
 */
@Controller
public class PageController {

  /**
   * 欢迎页（系统默认启动页）
   */
  @GetMapping("/welcome")
  public String welcome() {
    return "welcome";
  }

  /**
   * 首页（需要登录后访问）
   */
  @GetMapping({ "/", "/home" })
  public String home() {
    return "home";
  }

  /**
   * 我的闲置
   */
  @GetMapping("/myItems")
  public String myItems() {
    return "myItems";
  }

  /**
   * 物流管理
   */
  @GetMapping("/logistics")
  public String logistics() {
    return "logistics";
  }

  /**
   * 个人中心
   */
  @GetMapping("/profile")
  public String profile() {
    return "profile";
  }

  /**
   * 通知中心
   */
  @GetMapping("/notifications")
  public String notifications() {
    return "notifications";
  }

  /**
   * 订单管理
   */
  @GetMapping("/orderManage")
  public String orderManage() {
    return "orderManage";
  }

}
