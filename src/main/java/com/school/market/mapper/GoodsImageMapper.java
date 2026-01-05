package com.school.market.mapper;

import com.school.market.entity.GoodsImage;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品图片Mapper接口
 */
public interface GoodsImageMapper {

    /**
     * 批量插入商品图片
     */
    int batchInsert(@Param("list") List<GoodsImage> list);

    /**
     * 根据商品ID查询图片列表
     */
    List<GoodsImage> selectByGoodsId(@Param("goodsId") Integer goodsId);

    /**
     * 根据商品ID删除图片
     */
    int deleteByGoodsId(@Param("goodsId") Integer goodsId);

}
