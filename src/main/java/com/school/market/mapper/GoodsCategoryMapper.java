package com.school.market.mapper;

import com.school.market.entity.GoodsCategory;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品品类Mapper接口
 */
public interface GoodsCategoryMapper {

    /**
     * 查询所有品类
     */
    List<GoodsCategory> selectAll();

    /**
     * 根据ID查询品类
     */
    GoodsCategory selectById(@Param("id") Integer id);

}
