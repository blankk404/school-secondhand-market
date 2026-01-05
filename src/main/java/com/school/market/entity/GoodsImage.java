package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;

/**
 * 商品图片实体类
 */
@Data
public class GoodsImage implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 图片ID
     */
    private Integer id;

    /**
     * 关联的商品ID
     */
    private Integer goodsId;

    /**
     * 图片存储路径
     */
    private String imgPath;

    /**
     * 图片排序（数字越小越靠前）
     */
    private Integer sort;

}
