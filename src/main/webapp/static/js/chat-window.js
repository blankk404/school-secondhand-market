/**
 * 聊天窗口组件
 */
var ChatWindow = {
    currentChatUserId: null,
    currentChatUserName: '',
    contextPath: '',

    init: function(contextPath) {
        this.contextPath = contextPath;
        this.createChatWindow();
        this.bindEvents();
    },

    createChatWindow: function() {
        var html = '<div class="chat-window-component" id="chatWindowComponent" style="display: none;">' +
            '  <div class="chat-window-header">' +
            '    <div>' +
            '      <i class="fas fa-comments"></i>' +
            '      <span id="chatWindowTitle">聊天</span>' +
            '    </div>' +
            '    <button class="btn btn-sm btn-light" onclick="ChatWindow.close()">' +
            '      <i class="fas fa-times"></i>' +
            '    </button>' +
            '  </div>' +
            '  <div class="chat-window-body" id="chatWindowBody"></div>' +
            '  <div class="chat-window-footer">' +
            '    <div class="chat-window-input">' +
            '      <input type="text" class="form-control" id="chatMessageInput" placeholder="输入消息...">' +
            '      <button class="btn btn-primary" onclick="ChatWindow.sendMessage()">' +
            '        <i class="fas fa-paper-plane"></i>' +
            '      </button>' +
            '    </div>' +
            '  </div>' +
            '</div>';

        $('body').append(html);

        // 添加样式
        var style = '<style>' +
            '.chat-window-component {' +
            '  position: fixed;' +
            '  bottom: 20px;' +
            '  right: 20px;' +
            '  width: 400px;' +
            '  background: white;' +
            '  border-radius: 10px;' +
            '  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);' +
            '  z-index: 9999;' +
            '  display: flex;' +
            '  flex-direction: column;' +
            '  max-height: 600px;' +
            '}' +
            '.chat-window-header {' +
            '  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);' +
            '  color: white;' +
            '  padding: 15px;' +
            '  border-radius: 10px 10px 0 0;' +
            '  display: flex;' +
            '  justify-content: space-between;' +
            '  align-items: center;' +
            '}' +
            '.chat-window-body {' +
            '  flex: 1;' +
            '  overflow-y: auto;' +
            '  padding: 15px;' +
            '  height: 400px;' +
            '}' +
            '.chat-window-footer {' +
            '  padding: 15px;' +
            '  border-top: 1px solid #f0f0f0;' +
            '}' +
            '.chat-window-input {' +
            '  display: flex;' +
            '  gap: 10px;' +
            '}' +
            '.chat-window-message {' +
            '  margin-bottom: 15px;' +
            '  display: flex;' +
            '}' +
            '.chat-window-message.sent {' +
            '  justify-content: flex-end;' +
            '}' +
            '.message-bubble {' +
            '  max-width: 70%;' +
            '  padding: 10px 15px;' +
            '  border-radius: 15px;' +
            '  word-break: break-all;' +
            '  white-space: pre-wrap;' +
            '  display: inline-block;' +
            '}' +
            '.chat-window-message.received .message-bubble {' +
            '  background: #f0f0f0;' +
            '  color: #333;' +
            '}' +
            '.chat-window-message.sent .message-bubble {' +
            '  background: #667eea;' +
            '  color: white;' +
            '}' +
            '.message-time {' +
            '  font-size: 0.75rem;' +
            '  color: #999;' +
            '  margin-top: 5px;' +
            '}' +
            '</style>';

        $('head').append(style);
    },

    bindEvents: function() {
        var self = this;
        $('#chatMessageInput').keypress(function(e) {
            if (e.which === 13) {
                self.sendMessage();
            }
        });
    },

    open: function(userId, username) {
        this.currentChatUserId = userId;
        this.currentChatUserName = username;
        $('#chatWindowTitle').text(username);
        $('#chatWindowComponent').show();
        this.loadHistory();
        this.markAsRead(userId);
    },

    close: function() {
        $('#chatWindowComponent').hide();
        this.currentChatUserId = null;
    },

    loadHistory: function() {
        var self = this;
        if (!this.currentChatUserId) return;

        $.ajax({
            url: self.contextPath + '/chat/history',
            type: 'GET',
            data: { otherUserId: self.currentChatUserId },
            success: function(result) {
                if (result.code === 200) {
                    var messages = result.data;
                    var html = '';

                    messages.forEach(function(msg) {
                        var isSent = msg.receiverId === self.currentChatUserId;
                        var messageClass = isSent ? 'sent' : 'received';

                        html += '<div class="chat-window-message ' + messageClass + '">';
                        html += '  <div>';
                        html += '    <div class="message-bubble">' + msg.content + '</div>';
                        html += '    <div class="message-time">' + self.formatTime(msg.createTime) + '</div>';
                        html += '  </div>';
                        html += '</div>';
                    });

                    $('#chatWindowBody').html(html);
                    $('#chatWindowBody').scrollTop($('#chatWindowBody')[0].scrollHeight);
                }
            }
        });
    },

    sendMessage: function() {
        var self = this;
        if (!this.currentChatUserId) return;

        var content = $('#chatMessageInput').val().trim();
        if (!content) {
            alert('请输入消息内容');
            return;
        }

        $.ajax({
            url: self.contextPath + '/chat/sendMessage',
            type: 'POST',
            data: {
                receiverId: self.currentChatUserId,
                content: content
            },
            success: function(result) {
                if (result.code === 200) {
                    $('#chatMessageInput').val('');
                    self.loadHistory();
                } else {
                    alert(result.message);
                }
            }
        });
    },

    markAsRead: function(userId) {
        $.ajax({
            url: this.contextPath + '/chat/markAsRead',
            type: 'POST',
            data: { otherUserId: userId }
        });
    },

    formatTime: function(timestamp) {
        var date = new Date(timestamp);
        return String(date.getHours()).padStart(2, '0') + ':' + String(date.getMinutes()).padStart(2, '0');
    }
};

