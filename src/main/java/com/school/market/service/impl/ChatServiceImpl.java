package com.school.market.service.impl;

import com.school.market.entity.ChatMessage;
import com.school.market.mapper.ChatMessageMapper;
import com.school.market.service.ChatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

/**
 * 聊天Service实现类
 */
@Service
public class ChatServiceImpl implements ChatService {

    @Autowired
    private ChatMessageMapper chatMessageMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean sendMessage(ChatMessage message) {
        message.setIsRead(0); // 默认未读
        message.setCreateTime(new Date());
        int result = chatMessageMapper.insert(message);
        return result > 0;
    }

    @Override
    public List<ChatMessage> getChatHistory(Integer userId1, Integer userId2) {
        return chatMessageMapper.selectChatHistory(userId1, userId2);
    }

    @Override
    public List<Map<String, Object>> getChatList(Integer userId) {
        List<ChatMessage> messages = chatMessageMapper.selectChatList(userId);
        List<Map<String, Object>> chatList = new ArrayList<>();

        for (ChatMessage message : messages) {
            Map<String, Object> chat = new HashMap<>();

            // 确定对方是谁
            Integer otherUserId;
            String otherUserName;
            String otherUserAvatar;

            if (message.getSenderId().equals(userId)) {
                // 我是发送者，对方是接收者
                otherUserId = message.getReceiverId();
                otherUserName = message.getReceiverName();
                otherUserAvatar = message.getReceiverAvatar();
            } else {
                // 我是接收者，对方是发送者
                otherUserId = message.getSenderId();
                otherUserName = message.getSenderName();
                otherUserAvatar = message.getSenderAvatar();
            }

            chat.put("userId", otherUserId);
            chat.put("username", otherUserName);
            chat.put("avatarPath", otherUserAvatar);
            chat.put("lastMessage", message.getContent());
            chat.put("lastTime", message.getCreateTime());

            // 查询未读消息数
            int unreadCount = chatMessageMapper.countUnreadFromUser(otherUserId, userId);
            chat.put("unreadCount", unreadCount);

            chatList.add(chat);
        }

        return chatList;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean markAsRead(Integer senderId, Integer receiverId) {
        int result = chatMessageMapper.markAsRead(senderId, receiverId);
        return result >= 0;
    }

    @Override
    public int getUnreadCount(Integer userId) {
        return chatMessageMapper.countUnreadMessages(userId);
    }

    @Override
    public int getUnreadFromUser(Integer senderId, Integer receiverId) {
        return chatMessageMapper.countUnreadFromUser(senderId, receiverId);
    }

}

