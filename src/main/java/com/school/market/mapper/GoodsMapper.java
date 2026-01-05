package com.school.market.mapper;

import com.school.market.entity.Goods;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品Mapper接口
 */
public interface GoodsMapper {

    /**
     * 插入商品
     */
    int insert(Goods goods);

    /**
     * 根据ID查询商品
     */
    Goods selectById(@Param("id") Integer id);

    /**
     * 查询所有在售商品
     */
    List<Goods> selectOnSaleGoods();

    /**
     * 根据卖家ID和状态查询商品列表
     */
    List<Goods> selectBySellerIdAndStatus(@Param("sellerId") Integer sellerId, @Param("status") Integer status);

    /**
     * 更新商品
     */
    int update(Goods goods);

    /**
     * 删除商品
     */
    int deleteById(@Param("id") Integer id);

    /**
     * 搜索商品（支持分类筛选和关键词搜索）
     */
    List<Goods> searchGoods(@Param("categoryId") Integer categoryId, @Param("keyword") String keyword);

    /**
     * 查询用户收藏的商品列表
     */
    List<Goods> selectCollectedByUserId(@Param("userId") Integer userId);

}
