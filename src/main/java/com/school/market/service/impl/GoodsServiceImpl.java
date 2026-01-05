package com.school.market.service.impl;

import com.school.market.entity.*;
import com.school.market.mapper.*;
import com.school.market.service.GoodsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 商品Service实现类
 */
@Service
public class GoodsServiceImpl implements GoodsService {

    @Autowired
    private GoodsMapper goodsMapper;

    @Autowired
    private GoodsImageMapper goodsImageMapper;

    @Autowired
    private GoodsCategoryMapper goodsCategoryMapper;

    @Autowired
    private GoodsCollectionMapper goodsCollectionMapper;

    @Autowired
    private GoodsCommentMapper goodsCommentMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean publishGoods(Goods goods, List<String> imagePaths) throws Exception {
        // 设置商品状态为已上架
        goods.setStatus(1);
        goods.setCreateTime(new Date());

        // 插入商品
        int result = goodsMapper.insert(goods);
        if (result <= 0) {
            throw new Exception("商品发布失败");
        }

        // 插入商品图片
        if (imagePaths != null && !imagePaths.isEmpty()) {
            List<GoodsImage> imageList = new ArrayList<>();
            for (int i = 0; i < imagePaths.size(); i++) {
                GoodsImage image = new GoodsImage();
                image.setGoodsId(goods.getId());
                image.setImgPath(imagePaths.get(i));
                image.setSort(i);
                imageList.add(image);
            }
            goodsImageMapper.batchInsert(imageList);
        }

        return true;
    }

    @Override
    public Goods getGoodsDetailById(Integer id, Integer currentUserId) {
        Goods goods = goodsMapper.selectById(id);
        if (goods == null) {
            return null;
        }

        // 查询商品图片列表
        List<GoodsImage> imageList = goodsImageMapper.selectByGoodsId(id);
        goods.setImageList(imageList);

        // 查询当前用户是否收藏了该商品
        if (currentUserId != null) {
            GoodsCollection collection = goodsCollectionMapper.selectByUserIdAndGoodsId(currentUserId, id);
            goods.setIsCollected(collection != null);
        } else {
            goods.setIsCollected(false);
        }

        return goods;
    }

    @Override
    public List<Goods> getOnSaleGoodsList() {
        List<Goods> goodsList = goodsMapper.selectOnSaleGoods();
        // 为每个商品查询首张图片
        for (Goods goods : goodsList) {
            List<GoodsImage> imageList = goodsImageMapper.selectByGoodsId(goods.getId());
            goods.setImageList(imageList);
        }
        return goodsList;
    }

    @Override
    public List<Goods> getGoodsBySellerIdAndStatus(Integer sellerId, Integer status) {
        List<Goods> goodsList = goodsMapper.selectBySellerIdAndStatus(sellerId, status);
        // 为每个商品查询首张图片
        for (Goods goods : goodsList) {
            List<GoodsImage> imageList = goodsImageMapper.selectByGoodsId(goods.getId());
            goods.setImageList(imageList);
        }
        return goodsList;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateGoods(Goods goods) {
        int result = goodsMapper.update(goods);
        return result > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteGoods(Integer id) {
        // 删除商品图片
        goodsImageMapper.deleteByGoodsId(id);
        // 删除商品
        int result = goodsMapper.deleteById(id);
        return result > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean offShelfGoods(Integer id) {
        Goods goods = new Goods();
        goods.setId(id);
        goods.setStatus(3); // 3-已下架
        return updateGoods(goods);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean onShelfGoods(Integer id) {
        Goods goods = new Goods();
        goods.setId(id);
        goods.setStatus(1); // 1-已上架
        return updateGoods(goods);
    }

    @Override
    public List<GoodsCategory> getAllCategories() {
        return goodsCategoryMapper.selectAll();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean toggleCollection(Integer userId, Integer goodsId) {
        // 查询是否已收藏
        GoodsCollection collection = goodsCollectionMapper.selectByUserIdAndGoodsId(userId, goodsId);
        if (collection != null) {
            // 已收藏，取消收藏
            int result = goodsCollectionMapper.delete(userId, goodsId);
            return result > 0;
        } else {
            // 未收藏，添加收藏
            GoodsCollection newCollection = new GoodsCollection();
            newCollection.setUserId(userId);
            newCollection.setGoodsId(goodsId);
            newCollection.setCreateTime(new Date());
            int result = goodsCollectionMapper.insert(newCollection);
            return result > 0;
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean addComment(GoodsComment comment) {
        comment.setCreateTime(new Date());
        int result = goodsCommentMapper.insert(comment);
        return result > 0;
    }

    @Override
    public List<GoodsComment> getCommentListByGoodsId(Integer goodsId) {
        // 查询一级评论
        List<GoodsComment> commentList = goodsCommentMapper.selectByGoodsId(goodsId);
        // 为每个一级评论查询回复列表
        for (GoodsComment comment : commentList) {
            List<GoodsComment> replyList = goodsCommentMapper.selectByParentId(comment.getId());
            comment.setReplyList(replyList);
        }
        return commentList;
    }

    @Override
    public List<Goods> searchGoods(Integer categoryId, String keyword) {
        List<Goods> goodsList = goodsMapper.searchGoods(categoryId, keyword);
        // 为每个商品查询首张图片
        for (Goods goods : goodsList) {
            List<GoodsImage> imageList = goodsImageMapper.selectByGoodsId(goods.getId());
            goods.setImageList(imageList);
        }
        return goodsList;
    }

    @Override
    public List<Goods> getCollectedGoodsByUserId(Integer userId) {
        List<Goods> goodsList = goodsMapper.selectCollectedByUserId(userId);
        // 为每个商品查询首张图片
        for (Goods goods : goodsList) {
            List<GoodsImage> imageList = goodsImageMapper.selectByGoodsId(goods.getId());
            goods.setImageList(imageList);
        }
        return goodsList;
    }

}
