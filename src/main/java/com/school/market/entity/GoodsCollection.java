package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;

/**
 * 商品收藏实体类
 */
@Data
public class GoodsCollection implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 收藏ID
     */
    private Integer id;

    /**
     * 收藏人ID
     */
    private Integer userId;

    /**
     * 被收藏的商品ID
     */
    private Integer goodsId;

    /**
     * 收藏时间
     */
    private Date createTime;

}
