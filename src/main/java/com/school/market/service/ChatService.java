package com.school.market.service;

import com.school.market.entity.ChatMessage;

import java.util.List;
import java.util.Map;

/**
 * 聊天Service接口
 */
public interface ChatService {

    /**
     * 发送消息
     */
    boolean sendMessage(ChatMessage message);

    /**
     * 查询两个用户之间的聊天记录
     */
    List<ChatMessage> getChatHistory(Integer userId1, Integer userId2);

    /**
     * 查询用户的聊天列表（最近联系人）
     */
    List<Map<String, Object>> getChatList(Integer userId);

    /**
     * 标记消息为已读
     */
    boolean markAsRead(Integer senderId, Integer receiverId);

    /**
     * 查询未读消息数量
     */
    int getUnreadCount(Integer userId);

    /**
     * 查询与某人的未读消息数量
     */
    int getUnreadFromUser(Integer senderId, Integer receiverId);

}

