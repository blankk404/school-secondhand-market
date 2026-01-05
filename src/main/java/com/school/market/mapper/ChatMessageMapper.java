package com.school.market.mapper;

import com.school.market.entity.ChatMessage;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 聊天消息Mapper接口
 */
public interface ChatMessageMapper {

    /**
     * 插入消息
     */
    int insert(ChatMessage message);

    /**
     * 查询两个用户之间的聊天记录
     */
    List<ChatMessage> selectChatHistory(@Param("userId1") Integer userId1, @Param("userId2") Integer userId2);

    /**
     * 查询用户的聊天列表（最近联系人）
     */
    List<ChatMessage> selectChatList(@Param("userId") Integer userId);

    /**
     * 标记消息为已读
     */
    int markAsRead(@Param("senderId") Integer senderId, @Param("receiverId") Integer receiverId);

    /**
     * 查询未读消息数量
     */
    int countUnreadMessages(@Param("userId") Integer userId);

    /**
     * 查询与某人的未读消息数量
     */
    int countUnreadFromUser(@Param("senderId") Integer senderId, @Param("receiverId") Integer receiverId);

}

