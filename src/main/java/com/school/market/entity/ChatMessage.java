package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;

/**
 * 聊天消息实体类
 */
@Data
public class ChatMessage implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 消息ID
     */
    private Integer id;

    /**
     * 发送者ID
     */
    private Integer senderId;

    /**
     * 接收者ID
     */
    private Integer receiverId;

    /**
     * 消息内容
     */
    private String content;

    /**
     * 是否已读：0-未读 1-已读
     */
    private Integer isRead;

    /**
     * 发送时间
     */
    private Date createTime;

    // ===== 扩展字段（非数据库字段） =====

    /**
     * 发送者用户名
     */
    private String senderName;

    /**
     * 发送者头像
     */
    private String senderAvatar;

    /**
     * 接收者用户名
     */
    private String receiverName;

    /**
     * 接收者头像
     */
    private String receiverAvatar;

    /**
     * 是否是当前用户发送的消息（用于前端显示）
     */
    private Boolean isSent;

}

