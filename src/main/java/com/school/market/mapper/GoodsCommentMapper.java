package com.school.market.mapper;

import com.school.market.entity.GoodsComment;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品评论Mapper接口
 */
public interface GoodsCommentMapper {

    /**
     * 插入评论
     */
    int insert(GoodsComment comment);

    /**
     * 根据商品ID查询一级评论（不包括回复）
     */
    List<GoodsComment> selectByGoodsId(@Param("goodsId") Integer goodsId);

    /**
     * 根据父评论ID查询回复列表
     */
    List<GoodsComment> selectByParentId(@Param("parentId") Integer parentId);

    /**
     * 删除评论（软删除）
     */
    int deleteById(@Param("id") Integer id);

}
