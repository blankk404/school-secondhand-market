package com.school.market.service;

import com.school.market.entity.OrderEvaluation;

import java.util.List;

/**
 * 订单评价Service接口
 */
public interface OrderEvaluationService {

  /**
   * 创建评价
   */
  boolean createEvaluation(Integer orderId, Integer evaluatorId, Integer score, String content);

  /**
   * 查询用户收到的评价列表
   */
  List<OrderEvaluation> getReceivedEvaluations(Integer userId);

  /**
   * 检查用户是否已对订单进行评价
   */
  boolean hasEvaluated(Integer orderId, Integer evaluatorId);

  /**
   * 根据订单ID查询所有评价
   */
  List<OrderEvaluation> getEvaluationsByOrderId(Integer orderId);
}
