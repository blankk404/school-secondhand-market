package com.school.market.mapper;

import com.school.market.entity.Logistics;
import org.apache.ibatis.annotations.Param;

public interface LogisticsMapper {

  Logistics selectByOrderId(@Param("orderId") Integer orderId);

  int insert(Logistics logistics);

  int updateStatusByOrderId(@Param("orderId") Integer orderId, @Param("status") Integer status);
}
