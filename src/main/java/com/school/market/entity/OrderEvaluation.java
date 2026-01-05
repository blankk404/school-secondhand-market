package com.school.market.entity;

import java.util.Date;

/**
 * 订单评价实体类
 */
public class OrderEvaluation {

  private Integer id;
  private Integer orderId;
  private Integer evaluatorId;
  private Integer evaluatorRole; // 1-买家评价卖家 2-卖家评价买家
  private Integer score; // 评分（1-5星）
  private String content;
  private Date createTime;

  // 关联查询字段（非数据库字段）
  private String evaluatorName; // 评价人用户名
  private String evaluatorAvatar; // 评价人头像
  private String goodsTitle; // 商品标题
  private String orderNo; // 订单编号

  public OrderEvaluation() {
  }

  public Integer getId() {
    return id;
  }

  public void setId(Integer id) {
    this.id = id;
  }

  public Integer getOrderId() {
    return orderId;
  }

  public void setOrderId(Integer orderId) {
    this.orderId = orderId;
  }

  public Integer getEvaluatorId() {
    return evaluatorId;
  }

  public void setEvaluatorId(Integer evaluatorId) {
    this.evaluatorId = evaluatorId;
  }

  public Integer getEvaluatorRole() {
    return evaluatorRole;
  }

  public void setEvaluatorRole(Integer evaluatorRole) {
    this.evaluatorRole = evaluatorRole;
  }

  public Integer getScore() {
    return score;
  }

  public void setScore(Integer score) {
    this.score = score;
  }

  public String getContent() {
    return content;
  }

  public void setContent(String content) {
    this.content = content;
  }

  public Date getCreateTime() {
    return createTime;
  }

  public void setCreateTime(Date createTime) {
    this.createTime = createTime;
  }

  public String getEvaluatorName() {
    return evaluatorName;
  }

  public void setEvaluatorName(String evaluatorName) {
    this.evaluatorName = evaluatorName;
  }

  public String getEvaluatorAvatar() {
    return evaluatorAvatar;
  }

  public void setEvaluatorAvatar(String evaluatorAvatar) {
    this.evaluatorAvatar = evaluatorAvatar;
  }

  public String getGoodsTitle() {
    return goodsTitle;
  }

  public void setGoodsTitle(String goodsTitle) {
    this.goodsTitle = goodsTitle;
  }

  public String getOrderNo() {
    return orderNo;
  }

  public void setOrderNo(String orderNo) {
    this.orderNo = orderNo;
  }
}
