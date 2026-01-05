package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 商品评论实体类
 */
@Data
public class GoodsComment implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 评论ID
     */
    private Integer id;

    /**
     * 商品ID
     */
    private Integer goodsId;

    /**
     * 评论人ID
     */
    private Integer userId;

    /**
     * 父评论ID：0=一级评论，>0=回复该ID的评论
     */
    private Integer parentId;

    /**
     * 评论/回复内容
     */
    private String content;

    /**
     * 评论时间
     */
    private Date createTime;

    /**
     * 是否已删除：0-未删除 1-已删除
     */
    private Integer isDeleted;

    // ===== 扩展字段（非数据库字段） =====

    /**
     * 评论人用户名
     */
    private String username;

    /**
     * 评论人头像
     */
    private String avatarPath;

    /**
     * 回复列表
     */
    private List<GoodsComment> replyList;

}
