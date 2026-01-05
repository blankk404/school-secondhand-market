package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;

/**
 * 商品品类实体类
 */
@Data
public class GoodsCategory implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 品类ID
     */
    private Integer id;

    /**
     * 品类名称
     */
    private String categoryName;

    /**
     * 创建时间
     */
    private Date createTime;

}
