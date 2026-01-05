package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

/**
 * 商品实体类
 */
@Data
public class Goods implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 商品ID
     */
    private Integer id;

    /**
     * 商品标题
     */
    private String goodsTitle;

    /**
     * 二手价格
     */
    private BigDecimal price;

    /**
     * 原价
     */
    private BigDecimal originalPrice;

    /**
     * 品类ID
     */
    private Integer categoryId;

    /**
     * 商品描述
     */
    private String description;

    /**
     * 商品主图路径（已废弃，使用goods_image表）
     */
    private String imgPath;

    /**
     * 卖家ID
     */
    private Integer sellerId;

    /**
     * 商品状态：1-已上架 2-已售出 3-已下架
     */
    private Integer status;

    /**
     * 发布时间
     */
    private Date createTime;

    // ===== 扩展字段（非数据库字段） =====

    /**
     * 品类名称
     */
    private String categoryName;

    /**
     * 卖家用户名
     */
    private String sellerName;

    /**
     * 商品图片列表
     */
    private List<GoodsImage> imageList;

    /**
     * 是否已收藏（当前登录用户）
     */
    private Boolean isCollected;

}
