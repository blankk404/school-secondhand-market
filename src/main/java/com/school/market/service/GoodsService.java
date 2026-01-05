package com.school.market.service;

import com.school.market.entity.Goods;
import com.school.market.entity.GoodsCategory;
import com.school.market.entity.GoodsComment;

import java.util.List;

/**
 * 商品Service接口
 */
public interface GoodsService {

    /**
     * 发布商品
     */
    boolean publishGoods(Goods goods, List<String> imagePaths) throws Exception;

    /**
     * 根据ID查询商品详情（包含图片列表）
     */
    Goods getGoodsDetailById(Integer id, Integer currentUserId);

    /**
     * 查询所有在售商品
     */
    List<Goods> getOnSaleGoodsList();

    /**
     * 根据卖家ID和状态查询商品列表
     */
    List<Goods> getGoodsBySellerIdAndStatus(Integer sellerId, Integer status);

    /**
     * 更新商品
     */
    boolean updateGoods(Goods goods);

    /**
     * 删除商品
     */
    boolean deleteGoods(Integer id);

    /**
     * 下架商品
     */
    boolean offShelfGoods(Integer id);

    /**
     * 上架商品
     */
    boolean onShelfGoods(Integer id);

    /**
     * 查询所有品类
     */
    List<GoodsCategory> getAllCategories();

    /**
     * 收藏/取消收藏商品
     */
    boolean toggleCollection(Integer userId, Integer goodsId);

    /**
     * 添加评论
     */
    boolean addComment(GoodsComment comment);

    /**
     * 查询商品的评论列表（包含回复）
     */
    List<GoodsComment> getCommentListByGoodsId(Integer goodsId);

    /**
     * 搜索商品（支持分类筛选和关键词搜索）
     */
    List<Goods> searchGoods(Integer categoryId, String keyword);

    /**
     * 查询用户收藏的商品列表
     */
    List<Goods> getCollectedGoodsByUserId(Integer userId);

}
