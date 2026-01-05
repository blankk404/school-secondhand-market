package com.school.market.service.impl;

import com.school.market.entity.OrderEvaluation;
import com.school.market.entity.OrderInfo;
import com.school.market.mapper.OrderEvaluationMapper;
import com.school.market.mapper.OrderInfoMapper;
import com.school.market.service.OrderEvaluationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 订单评价Service实现类
 */
@Service
public class OrderEvaluationServiceImpl implements OrderEvaluationService {

  @Autowired
  private OrderEvaluationMapper evaluationMapper;

  @Autowired
  private OrderInfoMapper orderInfoMapper;

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean createEvaluation(Integer orderId, Integer evaluatorId, Integer score, String content) {
    // 查询订单信息
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    // 验证订单状态（只有已完成的订单才能评价）
    if (order.getStatus() != 3) {
      throw new RuntimeException("只有已完成的订单才能评价");
    }

    // 验证评价人权限（必须是买家或卖家）
    boolean isBuyer = order.getBuyerId().equals(evaluatorId);
    boolean isSeller = order.getSellerId().equals(evaluatorId);

    if (!isBuyer && !isSeller) {
      throw new RuntimeException("无权评价此订单");
    }

    // 检查是否已经评价过
    int existingCount = evaluationMapper.countByOrderIdAndEvaluatorId(orderId, evaluatorId);
    if (existingCount > 0) {
      throw new RuntimeException("您已经评价过此订单");
    }

    // 创建评价对象
    OrderEvaluation evaluation = new OrderEvaluation();
    evaluation.setOrderId(orderId);
    evaluation.setEvaluatorId(evaluatorId);
    evaluation.setEvaluatorRole(isBuyer ? 1 : 2); // 1-买家评价卖家 2-卖家评价买家
    evaluation.setScore(score);
    evaluation.setContent(content);

    int result = evaluationMapper.insert(evaluation);
    return result > 0;
  }

  @Override
  public List<OrderEvaluation> getReceivedEvaluations(Integer userId) {
    return evaluationMapper.selectReceivedEvaluations(userId);
  }

  @Override
  public boolean hasEvaluated(Integer orderId, Integer evaluatorId) {
    int count = evaluationMapper.countByOrderIdAndEvaluatorId(orderId, evaluatorId);
    return count > 0;
  }

  @Override
  public List<OrderEvaluation> getEvaluationsByOrderId(Integer orderId) {
    return evaluationMapper.selectByOrderId(orderId);
  }
}
