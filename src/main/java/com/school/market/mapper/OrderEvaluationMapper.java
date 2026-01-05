package com.school.market.mapper;

import com.school.market.entity.OrderEvaluation;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单评价Mapper接口
 */
@Mapper
public interface OrderEvaluationMapper {

  /**
   * 插入评价
   */
  int insert(OrderEvaluation evaluation);

  /**
   * 根据订单ID和评价人角色查询评价
   */
  OrderEvaluation selectByOrderIdAndRole(@Param("orderId") Integer orderId,
      @Param("evaluatorRole") Integer evaluatorRole);

  /**
   * 查询用户收到的评价列表（作为被评价人）
   * 
   * @param userId 用户ID
   * @return 评价列表（包含评价人信息）
   */
  List<OrderEvaluation> selectReceivedEvaluations(@Param("userId") Integer userId);

  /**
   * 根据订单ID查询所有评价
   */
  List<OrderEvaluation> selectByOrderId(@Param("orderId") Integer orderId);

  /**
   * 检查用户是否已对订单进行评价
   */
  int countByOrderIdAndEvaluatorId(@Param("orderId") Integer orderId, @Param("evaluatorId") Integer evaluatorId);
}
