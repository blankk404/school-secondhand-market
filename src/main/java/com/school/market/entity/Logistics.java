package com.school.market.entity;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
public class Logistics implements Serializable {

  private static final long serialVersionUID = 1L;

  private Integer id;

  private Integer orderId;

  private String logisticsNo;

  private Integer status;

  private String courier;

  private Date updateTime;
}
