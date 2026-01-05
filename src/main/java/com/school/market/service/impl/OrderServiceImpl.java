package com.school.market.service.impl;

import com.school.market.entity.Goods;
import com.school.market.entity.Logistics;
import com.school.market.entity.OrderInfo;
import com.school.market.mapper.GoodsMapper;
import com.school.market.mapper.LogisticsMapper;
import com.school.market.mapper.OrderInfoMapper;
import com.school.market.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Random;

/**
 * 订单Service实现类
 */
@Service
public class OrderServiceImpl implements OrderService {

  @Autowired
  private OrderInfoMapper orderInfoMapper;

  @Autowired
  private GoodsMapper goodsMapper;

  @Autowired
  private LogisticsMapper logisticsMapper;

  @Override
  @Transactional(rollbackFor = Exception.class)
  public OrderInfo createOrder(Integer goodsId, Integer buyerId, String address, String phone) {
    // 查询商品信息
    Goods goods = goodsMapper.selectById(goodsId);
    if (goods == null) {
      throw new RuntimeException("商品不存在");
    }

    // 检查商品状态
    if (goods.getStatus() != 1) {
      throw new RuntimeException("商品已下架或已售出");
    }

    // 生成订单编号
    String orderNo = generateOrderNo();

    // 创建订单
    OrderInfo orderInfo = new OrderInfo();
    orderInfo.setOrderNo(orderNo);
    orderInfo.setGoodsId(goodsId);
    orderInfo.setBuyerId(buyerId);
    orderInfo.setSellerId(goods.getSellerId());
    orderInfo.setTotalPrice(goods.getPrice());
    orderInfo.setReceiveAddress(address != null ? address : "");
    orderInfo.setReceivePhone(phone != null ? phone : "");
    orderInfo.setStatus(0); // 待付款
    orderInfo.setCreateTime(new Date());

    orderInfoMapper.insert(orderInfo);

    return orderInfo;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean payOrder(Integer orderId, String receiveAddress, String receivePhone) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (order.getStatus() != 0) {
      throw new RuntimeException("订单状态不正确");
    }

    // 更新订单信息（状态、地址、电话）
    OrderInfo updateOrder = new OrderInfo();
    updateOrder.setId(orderId);
    updateOrder.setStatus(1);
    if (receiveAddress != null && !receiveAddress.trim().isEmpty()) {
      updateOrder.setReceiveAddress(receiveAddress.trim());
    }
    if (receivePhone != null && !receivePhone.trim().isEmpty()) {
      updateOrder.setReceivePhone(receivePhone.trim());
    }

    int result = orderInfoMapper.updateOrder(updateOrder);

    // 更新商品状态为已售出
    if (result > 0) {
      Goods goods = new Goods();
      goods.setId(order.getGoodsId());
      goods.setStatus(2); // 已售出
      goodsMapper.update(goods);
    }

    return result > 0;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean cancelOrder(Integer orderId) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (order.getStatus() != 0) {
      throw new RuntimeException("只能取消待付款订单");
    }

    // 更新订单状态为已取消
    int result = orderInfoMapper.updateStatus(orderId, 4);

    return result > 0;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean confirmShip(Integer orderId) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (order.getStatus() != 1) {
      throw new RuntimeException("订单状态不正确");
    }

    // 更新订单状态为待收货
    int result = orderInfoMapper.updateStatus(orderId, 2);

    return result > 0;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean shipOrder(Integer orderId, String deliveryMethod, String sellerPhone, String sellerAddress,
      String expressCompany, String expressNo) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (order.getStatus() != 1) {
      throw new RuntimeException("订单状态不正确");
    }

    // 更新订单信息
    OrderInfo updateOrder = new OrderInfo();
    updateOrder.setId(orderId);
    updateOrder.setStatus(2); // 更新为待收货
    updateOrder.setSellerDeliveryAddress(sellerAddress);
    updateOrder.setSellerDeliveryPhone(sellerPhone);

    boolean isExpress = "express".equals(deliveryMethod);

    // 设置发货方式
    updateOrder.setDeliveryType(isExpress ? 2 : 1);

    // 如果是快递，设置快递信息
    if (isExpress) {
      updateOrder.setExpressCompany(expressCompany);
      updateOrder.setExpressNo(expressNo);
    }

    int result = orderInfoMapper.updateOrder(updateOrder);

    if (result > 0) {
      // 自配送：创建物流信息，初始状态直接设为"配送中"（自配送发货即开始配送）
      if (!isExpress) {
        Logistics logistics = logisticsMapper.selectByOrderId(orderId);
        if (logistics == null) {
          Logistics newLogistics = new Logistics();
          newLogistics.setOrderId(orderId);
          newLogistics.setLogisticsNo("");
          newLogistics.setStatus(1); // 配送中（自配送发货后直接进入配送中状态）
          newLogistics.setCourier("");
          newLogistics.setUpdateTime(new Date());
          logisticsMapper.insert(newLogistics);
        } else {
          logisticsMapper.updateStatusByOrderId(orderId, 1);
        }
      }
      // 注：发货后订单状态已变为2（待收货），买家可以在"通知中心-物流通知"看到
    }

    return result > 0;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean confirmReceive(Integer orderId) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (order.getStatus() != 2) {
      throw new RuntimeException("订单状态不正确");
    }

    // 更新订单状态为已完成
    int result = orderInfoMapper.updateStatus(orderId, 3);

    return result > 0;
  }

  @Override
  public OrderInfo getOrderById(Integer id) {
    return orderInfoMapper.selectById(id);
  }

  @Override
  public OrderInfo getOrderByOrderNo(String orderNo) {
    return orderInfoMapper.selectByOrderNo(orderNo);
  }

  @Override
  public List<OrderInfo> getBuyerOrders(Integer buyerId, Integer status) {
    return orderInfoMapper.selectByBuyerIdAndStatus(buyerId, status);
  }

  @Override
  public List<OrderInfo> getSellerOrders(Integer sellerId, Integer status) {
    return orderInfoMapper.selectBySellerIdAndStatus(sellerId, status);
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean updateReceiveInfo(Integer orderId, Integer buyerId, String receiveAddress, String receivePhone) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (!order.getBuyerId().equals(buyerId)) {
      throw new RuntimeException("无权操作");
    }

    if (order.getStatus() != 0) {
      throw new RuntimeException("仅支持修改待付款订单的收货信息");
    }

    OrderInfo updateOrder = new OrderInfo();
    updateOrder.setId(orderId);

    // 允许更新为空字符串（用户可能想清空某个字段）
    if (receiveAddress != null) {
      updateOrder.setReceiveAddress(receiveAddress.trim());
    }
    if (receivePhone != null) {
      updateOrder.setReceivePhone(receivePhone.trim());
    }

    int result = orderInfoMapper.updateOrder(updateOrder);
    return result > 0;
  }

  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean confirmDelivered(Integer orderId, Integer sellerId) {
    OrderInfo order = orderInfoMapper.selectById(orderId);
    if (order == null) {
      throw new RuntimeException("订单不存在");
    }

    if (!order.getSellerId().equals(sellerId)) {
      throw new RuntimeException("无权操作");
    }

    if (order.getStatus() != 2) {
      throw new RuntimeException("订单状态不正确");
    }

    if (order.getDeliveryType() == null || order.getDeliveryType() != 1) {
      throw new RuntimeException("仅支持自配送订单确认送达");
    }

    // 更新物流状态为"已送达"
    Logistics logistics = logisticsMapper.selectByOrderId(orderId);
    if (logistics == null) {
      Logistics newLogistics = new Logistics();
      newLogistics.setOrderId(orderId);
      newLogistics.setLogisticsNo("");
      newLogistics.setStatus(2); // 已送达
      newLogistics.setCourier("");
      newLogistics.setUpdateTime(new Date());
      logisticsMapper.insert(newLogistics);
    } else {
      logisticsMapper.updateStatusByOrderId(orderId, 2);
    }

    return true;
  }

  /**
   * 生成订单编号：格式为 yyyyMMdd + 6位随机数
   */
  private String generateOrderNo() {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
    String datePart = sdf.format(new Date());

    Random random = new Random();
    int randomPart = random.nextInt(900000) + 100000; // 生成6位随机数

    return datePart + randomPart;
  }

}
