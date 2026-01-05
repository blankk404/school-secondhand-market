<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <!DOCTYPE html>
    <html lang="zh-CN">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>通知中心 - 校园二手交易平台</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
      <style>
        .navbar {
          box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
          font-weight: bold;
          color: #667eea !important;
        }

        .nav-link {
          margin: 0 10px;
          font-weight: 500;
        }

        /* 未读消息红点 */
        .unread-badge {
          position: absolute;
          top: 8px;
          right: 8px;
          width: 8px;
          height: 8px;
          background: #ff4757;
          border-radius: 50%;
        }

        .page-header {
          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
          color: white;
          padding: 40px 0;
        }

        .content-section {
          padding: 60px 0;
          min-height: 60vh;
        }

        .notification-container {
          background: white;
          border-radius: 15px;
          box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
          padding: 30px;
          min-height: 70vh;
        }

        /* 左右布局 */
        .chat-layout {
          display: flex;
          height: 600px;
          border: 1px solid #e0e0e0;
          border-radius: 10px;
          overflow: hidden;
        }

        /* 左侧聊天列表 */
        .chat-sidebar {
          width: 320px;
          border-right: 1px solid #e0e0e0;
          display: flex;
          flex-direction: column;
          background: #f8f9fa;
        }

        .chat-sidebar-header {
          padding: 20px;
          border-bottom: 1px solid #e0e0e0;
          background: white;
        }

        .chat-sidebar-header h5 {
          margin: 0;
          color: #333;
          font-weight: 600;
        }

        .chat-list {
          flex: 1;
          overflow-y: auto;
        }

        .chat-list-item {
          padding: 15px 20px;
          cursor: pointer;
          transition: all 0.3s;
          border-bottom: 1px solid #e8e8e8;
          position: relative;
        }

        .chat-list-item:hover {
          background: #e9ecef;
        }

        .chat-list-item.active {
          background: #667eea;
          color: white;
        }

        .chat-list-item.active .chat-username,
        .chat-list-item.active .chat-last-message,
        .chat-list-item.active .chat-time {
          color: white !important;
        }

        .chat-avatar {
          width: 50px;
          height: 50px;
          border-radius: 50%;
          object-fit: cover;
          margin-right: 15px;
          position: relative;
        }

        .chat-info {
          flex: 1;
          min-width: 0;
        }

        .chat-username {
          font-weight: 600;
          color: #333;
          margin-bottom: 5px;
          display: flex;
          align-items: center;
          justify-content: space-between;
        }

        .chat-last-message {
          color: #666;
          font-size: 0.9rem;
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .chat-time {
          font-size: 0.75rem;
          color: #999;
          white-space: nowrap;
        }

        .unread-count {
          background: #ff4757;
          color: white;
          border-radius: 10px;
          padding: 2px 8px;
          font-size: 0.75rem;
          margin-left: 5px;
          display: inline-block;
        }

        /* 右侧聊天窗口 */
        .chat-main {
          flex: 1;
          display: flex;
          flex-direction: column;
          background: white;
        }

        .chat-header {
          padding: 20px;
          border-bottom: 1px solid #e0e0e0;
          background: #f8f9fa;
        }

        .chat-header h5 {
          margin: 0;
          color: #333;
          font-weight: 600;
        }

        .chat-messages {
          flex: 1;
          padding: 20px;
          overflow-y: auto;
          background: #f8f9fa;
          max-height: calc(600px - 70px - 90px);
        }

        .chat-message {
          display: flex;
          margin-bottom: 20px;
          align-items: flex-start;
        }

        .chat-message.sent {
          flex-direction: row-reverse;
        }

        .chat-message-avatar {
          width: 40px;
          height: 40px;
          border-radius: 50%;
          object-fit: cover;
          margin: 0 10px;
        }

        .chat-message-content {
          max-width: 60%;
        }

        .message-bubble {
          padding: 12px 18px;
          border-radius: 18px;
          word-break: break-all;
          white-space: pre-wrap;
          display: inline-block;
          max-width: 100%;
        }

        .chat-message.received .message-bubble {
          background: white;
          color: #333;
          border: 1px solid #e0e0e0;
        }

        .chat-message.sent .message-bubble {
          background: #667eea;
          color: white;
        }

        .message-time {
          font-size: 0.75rem;
          color: #999;
          margin-top: 5px;
        }

        .chat-message.sent .message-time {
          text-align: right;
        }

        .chat-input-area {
          padding: 20px;
          border-top: 1px solid #e0e0e0;
          background: white;
          flex-shrink: 0;
        }

        .chat-input-box {
          display: flex;
          align-items: center;
          gap: 10px;
        }

        .chat-input-box textarea {
          flex: 1;
          border: 1px solid #ddd;
          border-radius: 20px;
          padding: 10px 20px;
          resize: none;
          font-size: 1rem;
        }

        .chat-input-box textarea:focus {
          outline: none;
          border-color: #667eea;
          box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .chat-send-btn {
          background: #667eea;
          color: white;
          border: none;
          border-radius: 50%;
          width: 45px;
          height: 45px;
          cursor: pointer;
          transition: all 0.3s;
          display: flex;
          align-items: center;
          justify-content: center;
        }

        .chat-send-btn:hover {
          background: #5568d3;
          transform: scale(1.05);
        }

        .empty-state {
          display: flex;
          flex-direction: column;
          align-items: center;
          justify-content: center;
          height: 100%;
          color: #999;
        }

        .empty-state i {
          font-size: 4rem;
          margin-bottom: 20px;
        }

        /* 滚动条样式 */
        .chat-list::-webkit-scrollbar,
        .chat-messages::-webkit-scrollbar {
          width: 6px;
        }

        .chat-list::-webkit-scrollbar-thumb,
        .chat-messages::-webkit-scrollbar-thumb {
          background: #ccc;
          border-radius: 3px;
        }

        .chat-list::-webkit-scrollbar-track,
        .chat-messages::-webkit-scrollbar-track {
          background: #f1f1f1;
        }
      </style>
    </head>

    <body>
      <!-- 导航栏（与其他页面保持一致） -->
      <nav class="navbar navbar-expand-lg navbar-light bg-light sticky-top">
        <div class="container">
          <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <img src="${pageContext.request.contextPath}/static/logo/logo.webp" alt="Logo"
              style="height: 30px; margin-right: 8px;"> 杭师大二手市场
          </a>
          <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
              <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/home">
                  <i class="fas fa-home"></i> 首页
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/myItems">
                  <i class="fas fa-box"></i> 我的闲置
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/orderManage">
                  <i class="fas fa-list-alt"></i> 订单管理
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/logistics">
                  <i class="fas fa-truck"></i> 物流管理
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link active" href="${pageContext.request.contextPath}/notifications"
                  style="position: relative;">
                  <i class="fas fa-bell"></i> 通知中心
                  <span class="unread-badge" id="navUnreadBadge" style="display: none;"></span>
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/profile">
                  <i class="fas fa-user"></i> 个人中心
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link text-danger" href="${pageContext.request.contextPath}/user/logout">
                  <i class="fas fa-sign-out-alt"></i> 退出
                </a>
              </li>
            </ul>
          </div>
        </div>
      </nav>

      <!-- 页面标题 -->
      <div class="page-header">
        <div class="container">
          <h2><i class="fas fa-bell"></i> 通知中心</h2>
          <p class="mb-0">查看聊天消息与物流通知</p>
        </div>
      </div>

      <!-- 通知中心内容 -->
      <div class="content-section">
        <div class="container">
          <div class="notification-container">
            <!-- 选项卡导航 -->
            <ul class="nav nav-tabs mb-4" id="notificationTabs" role="tablist">
              <li class="nav-item" role="presentation">
                <button class="nav-link active" id="chat-tab" data-bs-toggle="tab" data-bs-target="#chatTab"
                  type="button" role="tab" aria-controls="chatTab" aria-selected="true">
                  <i class="fas fa-comments"></i> 聊天消息
                </button>
              </li>
              <li class="nav-item" role="presentation">
                <button class="nav-link" id="logistics-tab" data-bs-toggle="tab" data-bs-target="#logisticsTab"
                  type="button" role="tab" aria-controls="logisticsTab" aria-selected="false"
                  style="position: relative;">
                  <i class="fas fa-truck"></i> 物流通知
                  <span class="unread-badge" id="logisticsTabBadge" style="display: none; top: 5px; right: 5px;"></span>
                </button>
              </li>
            </ul>

            <!-- 选项卡内容 -->
            <div class="tab-content">
              <!-- 聊天消息 Tab -->
              <div class="tab-pane fade show active" id="chatTab" role="tabpanel" aria-labelledby="chat-tab">
                <div class="chat-layout">
                  <!-- 左侧：聊天列表 -->
                  <div class="chat-sidebar">
                    <div class="chat-sidebar-header">
                      <h5><i class="fas fa-comments"></i> 聊天消息</h5>
                    </div>
                    <div class="chat-list" id="chatList">
                      <!-- 聊天列表将通过 AJAX 加载 -->
                    </div>
                  </div>

                  <!-- 右侧：聊天窗口 -->
                  <div class="chat-main" id="chatMain">
                    <div class="empty-state">
                      <i class="fas fa-comments"></i>
                      <p>请从左侧选择一个聊天</p>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 物流通知 Tab -->
              <div class="tab-pane fade" id="logisticsTab" role="tabpanel" aria-labelledby="logistics-tab">
                <div id="logisticsNotifications">
                  <!-- 物流通知将通过 AJAX 加载 -->
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
      <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

      <script>
        var currentChatUserId = null;
        var currentChatUsername = null;
        var messageCheckInterval = null;

        $(document).ready(function () {
          // 加载聊天列表
          loadChatList();

          // 加载物流通知小红点
          checkPendingShipment();

          // 定期刷新聊天列表（每30秒）
          setInterval(loadChatList, 30000);

          // 定期检查待发货订单（每30秒）
          setInterval(checkPendingShipment, 30000);

          // 定期检查当前聊天的新消息（每5秒）
          messageCheckInterval = setInterval(function () {
            if (currentChatUserId) {
              loadChatHistory(currentChatUserId);
            }
          }, 5000);

          // 监听物流通知选项卡
          $('#logistics-tab').on('shown.bs.tab', function () {
            loadLogisticsNotifications();
          });
        });

        // 加载聊天列表
        function loadChatList() {
          $.get('${pageContext.request.contextPath}/chat/list', function (result) {
            if (result.code === 200) {
              renderChatList(result.data);
              updateUnreadBadge();
            }
          });
        }

        // 渲染聊天列表
        function renderChatList(chatList) {
          var $chatListDiv = $('#chatList');

          if (!chatList || chatList.length === 0) {
            $chatListDiv.html('<div class="empty-state"><i class="fas fa-inbox"></i><p>暂无聊天消息</p></div>');
            return;
          }

          var html = '';
          chatList.forEach(function (chat) {
            var activeClass = (currentChatUserId == chat.userId) ? 'active' : '';
            var unreadBadge = chat.unreadCount > 0 ? '<span class="unread-count">' + chat.unreadCount + '</span>' : '';
            var avatarSrc = chat.avatarPath || '/static/avatar/default_avatar.jpg';

            html += '<div class="chat-list-item ' + activeClass + '" data-user-id="' + chat.userId + '" data-username="' + chat.username + '">';
            html += '  <div class="d-flex align-items-start">';
            html += '    <img src="${pageContext.request.contextPath}' + avatarSrc + '" class="chat-avatar" alt="' + chat.username + '">';
            html += '    <div class="chat-info">';
            html += '      <div class="chat-username">';
            html += '        <span>' + chat.username + '</span>';
            html += '        ' + unreadBadge;
            html += '      </div>';
            html += '      <div class="chat-last-message">' + chat.lastMessage + '</div>';
            html += '    </div>';
            html += '  </div>';
            html += '</div>';
          });

          $chatListDiv.html(html);

          // 绑定点击事件
          $('.chat-list-item').click(function () {
            var userId = $(this).data('user-id');
            var username = $(this).data('username');
            openChat(userId, username);
          });
        }

        // 打开聊天
        function openChat(userId, username) {
          currentChatUserId = userId;
          currentChatUsername = username;

          // 更新列表中的active状态
          $('.chat-list-item').removeClass('active');
          $('.chat-list-item[data-user-id="' + userId + '"]').addClass('active');

          // 标记消息为已读
          markMessagesAsRead(userId);

          // 加载聊天历史
          loadChatHistory(userId);

          // 显示聊天界面
          showChatInterface(username);
        }

        // 显示聊天界面
        function showChatInterface(username) {
          var html = '';
          html += '<div class="chat-header">';
          html += '  <h5><i class="fas fa-user-circle"></i> ' + username + '</h5>';
          html += '</div>';
          html += '<div class="chat-messages" id="chatMessages"></div>';
          html += '<div class="chat-input-area">';
          html += '  <div class="chat-input-box">';
          html += '    <textarea id="messageInput" rows="1" placeholder="输入消息..." onkeypress="handleKeyPress(event)"></textarea>';
          html += '    <button class="chat-send-btn" onclick="sendMessage()">';
          html += '      <i class="fas fa-paper-plane"></i>';
          html += '    </button>';
          html += '  </div>';
          html += '</div>';

          $('#chatMain').html(html);
        }

        // 加载聊天历史
        function loadChatHistory(userId) {
          $.get('${pageContext.request.contextPath}/chat/history', {
            otherUserId: userId
          }, function (result) {
            if (result.code === 200) {
              renderMessages(result.data);
            }
          });
        }

        // 渲染消息
        function renderMessages(messages) {
          var $messagesDiv = $('#chatMessages');
          if (!$messagesDiv.length) return;

          var scrollHeight = $messagesDiv[0].scrollHeight;
          var scrollTop = $messagesDiv.scrollTop();
          var clientHeight = $messagesDiv[0].clientHeight;
          var isAtBottom = (scrollHeight - scrollTop - clientHeight) < 50;

          var html = '';
          if (!messages || messages.length === 0) {
            html = '<div class="empty-state"><i class="fas fa-comments"></i><p>暂无消息</p></div>';
          } else {
            messages.forEach(function (msg) {
              var messageClass = msg.isSent ? 'sent' : 'received';
              // 如果是我发送的，显示我的头像（senderAvatar），否则显示对方的头像（senderAvatar）
              var avatarSrc = msg.isSent ?
                (msg.senderAvatar || '/static/avatar/default_avatar.jpg') :
                (msg.senderAvatar || '/static/avatar/default_avatar.jpg');

              html += '<div class="chat-message ' + messageClass + '">';
              html += '  <img src="${pageContext.request.contextPath}' + avatarSrc + '" class="chat-message-avatar" alt="avatar">';
              html += '  <div class="chat-message-content">';
              html += '    <div class="message-bubble">' + escapeHtml(msg.content) + '</div>';
              html += '    <div class="message-time">' + formatTime(msg.createTime) + '</div>';
              html += '  </div>';
              html += '</div>';
            });
          }

          $messagesDiv.html(html);

          // 如果之前在底部，则滚动到底部
          if (isAtBottom || messages.length > 0) {
            $messagesDiv.scrollTop($messagesDiv[0].scrollHeight);
          }
        }

        // 发送消息
        function sendMessage() {
          if (!currentChatUserId) {
            alert('请先选择聊天对象');
            return;
          }

          var $input = $('#messageInput');
          var content = $input.val().trim();

          if (!content) {
            alert('请输入消息内容');
            return;
          }

          $.post('${pageContext.request.contextPath}/chat/sendMessage', {
            receiverId: currentChatUserId,
            content: content
          }, function (result) {
            if (result.code === 200) {
              $input.val('');
              loadChatHistory(currentChatUserId);
              loadChatList(); // 刷新聊天列表
            } else {
              alert(result.message || '发送失败');
            }
          });
        }

        // 标记消息为已读
        function markMessagesAsRead(otherUserId) {
          $.post('${pageContext.request.contextPath}/chat/markAsRead', {
            otherUserId: otherUserId
          }, function (result) {
            if (result.code === 200) {
              loadChatList(); // 刷新列表以更新未读数
              updateUnreadBadge();
            }
          });
        }

        // 更新未读消息徽章
        function updateUnreadBadge() {
          $.get('${pageContext.request.contextPath}/chat/unreadCount', function (result) {
            if (result.code === 200 && result.data > 0) {
              $('#navUnreadBadge').show();
            } else {
              $('#navUnreadBadge').hide();
            }
          });
        }

        // 回车发送消息
        function handleKeyPress(event) {
          if (event.key === 'Enter' && !event.shiftKey) {
            event.preventDefault();
            sendMessage();
          }
        }

        // HTML转义
        function escapeHtml(text) {
          var map = {
            '&': '&amp;',
            '<': '&lt;',
            '>': '&gt;',
            '"': '&quot;',
            "'": '&#039;'
          };
          return text.replace(/[&<>"']/g, function (m) { return map[m]; });
        }

        // 格式化时间
        function formatTime(dateStr) {
          var date = new Date(dateStr);
          var now = new Date();
          var diff = now - date;

          // 今天
          if (date.toDateString() === now.toDateString()) {
            return date.getHours().toString().padStart(2, '0') + ':' +
              date.getMinutes().toString().padStart(2, '0');
          }

          // 昨天
          var yesterday = new Date(now);
          yesterday.setDate(yesterday.getDate() - 1);
          if (date.toDateString() === yesterday.toDateString()) {
            return '昨天 ' + date.getHours().toString().padStart(2, '0') + ':' +
              date.getMinutes().toString().padStart(2, '0');
          }

          // 其他
          return (date.getMonth() + 1) + '-' + date.getDate() + ' ' +
            date.getHours().toString().padStart(2, '0') + ':' +
            date.getMinutes().toString().padStart(2, '0');
        }

        // 检查待发货订单数量
        function checkPendingShipment() {
          // 检查买家待收货订单和卖家待发货订单
          $.when(
            $.get('${pageContext.request.contextPath}/order/buyer/shippedList'),
            $.get('${pageContext.request.contextPath}/order/pendingShipment')
          ).done(function (buyerResult, sellerResult) {
            var buyerOrders = (buyerResult[0].code === 200 && buyerResult[0].data) ? buyerResult[0].data : [];
            var sellerOrders = (sellerResult[0].code === 200 && sellerResult[0].data) ? sellerResult[0].data : [];

            if (buyerOrders.length > 0 || sellerOrders.length > 0) {
              $('#navUnreadBadge').show();
              $('#logisticsTabBadge').show();
            } else {
              $('#logisticsTabBadge').hide();
              $.get('${pageContext.request.contextPath}/chat/unreadCount', function (chatResult) {
                if (!chatResult.data || chatResult.data === 0) {
                  $('#navUnreadBadge').hide();
                }
              });
            }
          });
        }

        // 加载物流通知
        function loadLogisticsNotifications() {
          // 同时加载买家待收货订单和卖家待发货订单
          $.when(
            $.get('${pageContext.request.contextPath}/order/buyer/shippedList'),
            $.get('${pageContext.request.contextPath}/order/pendingShipment')
          ).done(function (buyerResult, sellerResult) {
            var allOrders = [];

            // 买家待收货订单
            if (buyerResult[0].code === 200 && buyerResult[0].data) {
              buyerResult[0].data.forEach(function (order) {
                order.notificationType = 'buyer'; // 标记为买家视角
                allOrders.push(order);
              });
            }

            // 卖家待发货订单
            if (sellerResult[0].code === 200 && sellerResult[0].data) {
              sellerResult[0].data.forEach(function (order) {
                order.notificationType = 'seller'; // 标记为卖家视角
                allOrders.push(order);
              });
            }

            renderLogisticsNotifications(allOrders);
            checkPendingShipment();
          }).fail(function () {
            $('#logisticsNotifications').html('<div class="empty-state" style="height: 600px;"><i class="fas fa-truck"></i><p>暂无物流通知</p></div>');
          });
        }

        // 渲染物流通知
        function renderLogisticsNotifications(orders) {
          var html = '';
          if (!orders || orders.length === 0) {
            html = '<div class="empty-state" style="height: 600px;"><i class="fas fa-truck"></i><p>暂无物流通知</p></div>';
          } else {
            orders.forEach(function (order) {
              var deliveryText = '';
              var statusText = '';
              var statusIcon = 'fa-shipping-fast';
              var alertClass = 'alert-info';
              var buttonText = '查看物流';

              // 判断是买家还是卖家视角
              if (order.notificationType === 'seller') {
                // 卖家待发货订单
                statusText = '您有新订单待发货，请及时处理';
                statusIcon = 'fa-shipping-fast';
                alertClass = 'alert-warning';
                deliveryText = '买家已支付，等待您发货';
                buttonText = '去发货';
              } else {
                // 买家待收货订单
                if (order.deliveryType == 2) {
                  deliveryText = '发货方式：寄快递';
                  if (order.expressCompany && order.expressNo) {
                    deliveryText += '（' + order.expressCompany + '：' + order.expressNo + '）';
                  }
                  statusText = '卖家已发货，请关注快递物流信息';
                  statusIcon = 'fa-box';
                } else if (order.deliveryType == 1) {
                  // 自配送
                  deliveryText = '发货方式：自配送';
                  var logisticsStatus = order.logisticsStatus || 1;

                  if (logisticsStatus === 1) {
                    statusText = '商品正在配送中，请注意查收';
                    statusIcon = 'fa-truck';
                    alertClass = 'alert-primary';
                  } else if (logisticsStatus === 2) {
                    statusText = '商品已送达，请确认收货';
                    statusIcon = 'fa-check-circle';
                    alertClass = 'alert-success';
                  }
                } else {
                  deliveryText = '发货方式：待确认';
                  statusText = '卖家已发货，请关注物流信息';
                }
              }

              html += '<div class="alert ' + alertClass + ' alert-dismissible fade show" role="alert" style="position: relative;">';
              html += '  <span class="unread-badge" style="top: 10px; left: 10px;"></span>';
              html += '  <div class="d-flex align-items-center">';
              html += '    <div class="flex-grow-1" style="margin-left: 20px;">';
              html += '      <h5 class="alert-heading"><i class="fas ' + statusIcon + '"></i> 物流更新提醒</h5>';
              html += '      <p class="mb-2" style="font-weight: 600; font-size: 1.05rem;">' + statusText + '</p>';
              html += '      <p class="mb-2"><strong>订单编号：</strong>' + order.orderNo + '</p>';
              html += '      <p class="mb-2"><strong>商品名称：</strong>' + order.goodsTitle + '</p>';
              if (order.notificationType === 'seller') {
                html += '      <p class="mb-2"><strong>买家：</strong>' + order.buyerName + '</p>';
              } else {
                html += '      <p class="mb-2"><strong>卖家：</strong>' + order.sellerName + '</p>';
              }
              html += '      <p class="mb-0">' + deliveryText + '</p>';
              html += '    </div>';
              html += '    <div class="ms-3">';
              if (order.notificationType === 'seller') {
                html += '      <button type="button" class="btn btn-warning" onclick="goToShipPage(' + order.id + ')">';
                html += '        <i class="fas fa-shipping-fast"></i> ' + buttonText;
                html += '      </button>';
              } else {
                html += '      <button type="button" class="btn btn-primary" onclick="goToShipping(' + order.id + ')">';
                html += '        <i class="fas fa-truck"></i> ' + buttonText;
                html += '      </button>';
              }
              html += '    </div>';
              html += '  </div>';
              html += '  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close" onclick="checkPendingShipment()"></button>';
              html += '</div>';
            });
          }
          $('#logisticsNotifications').html(html);
        }

        // 跳转到物流管理页面
        function goToShipping(orderId) {
          window.location.href = '${pageContext.request.contextPath}/logistics?orderId=' + orderId;
        }

        // 跳转到发货页面
        function goToShipPage(orderId) {
          window.location.href = '${pageContext.request.contextPath}/order/shipConfirm/' + orderId;
        }
      </script>
    </body>

    </html>