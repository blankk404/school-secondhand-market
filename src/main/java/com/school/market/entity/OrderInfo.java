package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 订单实体类
 */
@Data
public class OrderInfo implements Serializable {

  private static final long serialVersionUID = 1L;

  /**
   * 订单ID
   */
  private Integer id;

  /**
   * 订单编号
   */
  private String orderNo;

  /**
   * 商品ID
   */
  private Integer goodsId;

  /**
   * 买家ID
   */
  private Integer buyerId;

  /**
   * 卖家ID
   */
  private Integer sellerId;

  /**
   * 订单金额
   */
  private BigDecimal totalPrice;

  /**
   * 收货地址
   */
  private String receiveAddress;

  /**
   * 联系电话
   */
  private String receivePhone;

  /**
   * 卖家发货地址
   */
  private String sellerDeliveryAddress;

  /**
   * 卖家发货电话
   */
  private String sellerDeliveryPhone;

  /**
   * 发货方式：1-自配送 2-寄快递
   */
  private Integer deliveryType;

  /**
   * 快递公司
   */
  private String expressCompany;

  /**
   * 快递单号
   */
  private String expressNo;

  /**
   * 订单状态：0-待付款 1-待发货 2-待收货 3-已完成 4-已取消
   */
  private Integer status;

  /**
   * 下单时间
   */
  private Date createTime;

  /**
   * 更新时间
   */
  private Date updateTime;

  private Integer logisticsStatus;

  // ===== 扩展字段（非数据库字段） =====

  /**
   * 商品标题
   */
  private String goodsTitle;

  /**
   * 商品主图
   */
  private String goodsImage;

  /**
   * 买家姓名
   */
  private String buyerName;

  /**
   * 买家电话
   */
  private String buyerPhone;

  /**
   * 收货地址
   */
  private String buyerAddress;

  /**
   * 卖家姓名
   */
  private String sellerName;

}
