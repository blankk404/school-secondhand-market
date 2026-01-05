package com.school.market.mapper;

import com.school.market.entity.GoodsCollection;
import org.apache.ibatis.annotations.Param;

/**
 * 商品收藏Mapper接口
 */
public interface GoodsCollectionMapper {

    /**
     * 添加收藏
     */
    int insert(GoodsCollection collection);

    /**
     * 取消收藏
     */
    int delete(@Param("userId") Integer userId, @Param("goodsId") Integer goodsId);

    /**
     * 查询用户是否收藏了某商品
     */
    GoodsCollection selectByUserIdAndGoodsId(@Param("userId") Integer userId, @Param("goodsId") Integer goodsId);

}
