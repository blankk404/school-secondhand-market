package com.school.market.service;

import com.school.market.entity.OrderInfo;

import java.util.List;

/**
 * 订单Service接口
 */
public interface OrderService {

  /**
   * 创建订单
   */
  OrderInfo createOrder(Integer goodsId, Integer buyerId, String address, String phone);

  /**
   * 支付订单
   */
  boolean payOrder(Integer orderId, String receiveAddress, String receivePhone);

  /**
   * 取消订单
   */
  boolean cancelOrder(Integer orderId);

  /**
   * 确认发货
   */
  boolean confirmShip(Integer orderId);

  /**
   * 发货（包含发货方式和物流信息）
   */
  boolean shipOrder(Integer orderId, String deliveryMethod, String sellerPhone, String sellerAddress,
      String expressCompany, String expressNo);

  /**
   * 确认收货
   */
  boolean confirmReceive(Integer orderId);

  /**
   * 根据ID查询订单
   */
  OrderInfo getOrderById(Integer id);

  /**
   * 根据订单编号查询订单
   */
  OrderInfo getOrderByOrderNo(String orderNo);

  /**
   * 查询买家订单列表
   */
  List<OrderInfo> getBuyerOrders(Integer buyerId, Integer status);

  /**
   * 查询卖家订单列表
   */
  List<OrderInfo> getSellerOrders(Integer sellerId, Integer status);

  boolean updateReceiveInfo(Integer orderId, Integer buyerId, String receiveAddress, String receivePhone);

  /**
   * 确认送达（自配送订单）
   */
  boolean confirmDelivered(Integer orderId, Integer sellerId);

}
