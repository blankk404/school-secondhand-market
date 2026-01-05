package com.school.market.controller;

import com.school.market.common.Result;
import com.school.market.entity.OrderEvaluation;
import com.school.market.entity.User;
import com.school.market.service.OrderEvaluationService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 订单评价Controller
 */
@Controller
@RequestMapping("/evaluation")
public class OrderEvaluationController {

  @Autowired
  private OrderEvaluationService evaluationService;

  /**
   * 创建评价
   */
  @PostMapping("/create")
  @ResponseBody
  public Result<String> createEvaluation(@RequestParam("orderId") Integer orderId,
      @RequestParam("score") Integer score,
      @RequestParam(value = "content", required = false, defaultValue = "") String content,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = evaluationService.createEvaluation(orderId, user.getId(), score, content);
      if (success) {
        return Result.success("评价成功");
      } else {
        return Result.error("评价失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 查询用户收到的评价列表
   */
  @GetMapping("/received")
  @ResponseBody
  public Result<List<OrderEvaluation>> getReceivedEvaluations(HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    List<OrderEvaluation> evaluations = evaluationService.getReceivedEvaluations(user.getId());
    return Result.success(evaluations);
  }

  /**
   * 检查用户是否已对订单进行评价
   */
  @GetMapping("/hasEvaluated")
  @ResponseBody
  public Result<Boolean> hasEvaluated(@RequestParam("orderId") Integer orderId, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    boolean hasEvaluated = evaluationService.hasEvaluated(orderId, user.getId());
    return Result.success(hasEvaluated);
  }

  /**
   * 根据订单ID查询所有评价
   */
  @GetMapping("/byOrderId")
  @ResponseBody
  public Result<List<OrderEvaluation>> getEvaluationsByOrderId(@RequestParam("orderId") Integer orderId) {
    List<OrderEvaluation> evaluations = evaluationService.getEvaluationsByOrderId(orderId);
    return Result.success(evaluations);
  }
}
