package com.school.market.controller;

import com.school.market.common.Result;
import com.school.market.entity.ChatMessage;
import com.school.market.entity.User;
import com.school.market.service.ChatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

/**
 * 聊天Controller
 */
@Controller
@RequestMapping("/chat")
public class ChatController {

    @Autowired
    private ChatService chatService;

    /**
     * 发送消息
     */
    @PostMapping("/sendMessage")
    @ResponseBody
    public Result<String> sendMessage(@RequestParam("receiverId") Integer receiverId,
                                      @RequestParam("content") String content,
                                      HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        if (content == null || content.trim().isEmpty()) {
            return Result.error("消息内容不能为空");
        }

        ChatMessage message = new ChatMessage();
        message.setSenderId(user.getId());
        message.setReceiverId(receiverId);
        message.setContent(content.trim());

        boolean success = chatService.sendMessage(message);
        if (success) {
            return Result.success("发送成功");
        } else {
            return Result.error("发送失败");
        }
    }

    /**
     * 获取聊天记录
     */
    @GetMapping("/history")
    @ResponseBody
    public Result<List<ChatMessage>> getChatHistory(@RequestParam("otherUserId") Integer otherUserId,
                                                    HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        List<ChatMessage> history = chatService.getChatHistory(user.getId(), otherUserId);

        // 为每条消息标记是否是当前用户发送的
        for (ChatMessage message : history) {
            message.setIsSent(message.getSenderId().equals(user.getId()));
        }

        return Result.success(history);
    }

    /**
     * 获取聊天列表（最近联系人）
     */
    @GetMapping("/list")
    @ResponseBody
    public Result<List<Map<String, Object>>> getChatList(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        List<Map<String, Object>> chatList = chatService.getChatList(user.getId());
        return Result.success(chatList);
    }

    /**
     * 标记消息为已读
     */
    @PostMapping("/markAsRead")
    @ResponseBody
    public Result<String> markAsRead(@RequestParam("otherUserId") Integer otherUserId,
                                     HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        boolean success = chatService.markAsRead(otherUserId, user.getId());
        if (success) {
            return Result.success("标记成功");
        } else {
            return Result.error("标记失败");
        }
    }

    /**
     * 获取未读消息数量
     */
    @GetMapping("/unreadCount")
    @ResponseBody
    public Result<Integer> getUnreadCount(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        int count = chatService.getUnreadCount(user.getId());
        return Result.success(count);
    }

}

