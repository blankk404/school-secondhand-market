package com.school.market.mapper;

import com.school.market.entity.OrderInfo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单Mapper接口
 */
public interface OrderInfoMapper {

  /**
   * 插入订单
   */
  int insert(OrderInfo orderInfo);

  /**
   * 根据ID查询订单
   */
  OrderInfo selectById(@Param("id") Integer id);

  /**
   * 根据订单编号查询订单
   */
  OrderInfo selectByOrderNo(@Param("orderNo") String orderNo);

  /**
   * 查询买家订单列表（按状态）
   */
  List<OrderInfo> selectByBuyerIdAndStatus(@Param("buyerId") Integer buyerId, @Param("status") Integer status);

  /**
   * 查询卖家订单列表（按状态）
   */
  List<OrderInfo> selectBySellerIdAndStatus(@Param("sellerId") Integer sellerId, @Param("status") Integer status);

  /**
   * 更新订单状态
   */
  int updateStatus(@Param("id") Integer id, @Param("status") Integer status);

  /**
   * 更新订单信息
   */
  int update(OrderInfo orderInfo);

  /**
   * 更新订单（包括状态、地址、电话等）
   */
  int updateOrder(OrderInfo orderInfo);

}
