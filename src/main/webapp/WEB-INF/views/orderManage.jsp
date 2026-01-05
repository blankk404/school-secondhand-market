<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 - 校园二手市场</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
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

      .page-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 40px 0;
      }

      .content-section {
        padding: 40px 0;
        min-height: 500px;
      }

      /* 侧边栏样式 */
      .sidebar {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        overflow: hidden;
      }

      .sidebar-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 15px 20px;
        font-weight: bold;
        font-size: 1.1rem;
      }

      .sidebar-nav {
        list-style: none;
        padding: 0;
        margin: 0;
      }

      .sidebar-nav-item {
        border-bottom: 1px solid #f0f0f0;
      }

      .sidebar-nav-item:last-child {
        border-bottom: none;
      }

      .sidebar-nav-link {
        display: block;
        padding: 15px 20px;
        color: #333;
        text-decoration: none;
        transition: all 0.3s;
        cursor: pointer;
      }

      .sidebar-nav-link:hover {
        background: #f8f9fa;
        color: #667eea;
        padding-left: 25px;
      }

      .sidebar-nav-link.active {
        background: #f0f4ff;
        color: #667eea;
        font-weight: bold;
        border-left: 4px solid #667eea;
      }

      .sidebar-nav-link i {
        margin-right: 10px;
        width: 20px;
        text-align: center;
      }

      /* 订单列表区域 */
      .order-area {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        padding: 30px;
        min-height: 500px;
      }

      .order-header {
        margin-bottom: 30px;
        padding-bottom: 20px;
        border-bottom: 2px solid #f0f0f0;
      }

      .order-title {
        font-size: 1.5rem;
        font-weight: bold;
        color: #333;
        margin: 0;
      }

      .empty-state {
        text-align: center;
        padding: 80px 20px;
      }

      .empty-state i {
        font-size: 5rem;
        color: #ddd;
        margin-bottom: 20px;
      }

      /* 订单卡片样式 */
      .order-item-card {
        background: white;
        border: 1px solid #e0e0e0;
        border-radius: 8px;
        margin-bottom: 20px;
        overflow: hidden;
      }

      .order-item-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 20px;
        background: #f8f9fa;
        border-bottom: 1px solid #e0e0e0;
      }

      .order-status-badge {
        padding: 5px 15px;
        border-radius: 20px;
        font-size: 0.875rem;
        font-weight: 500;
      }

      .order-status-badge.status-0 {
        background: #fff3cd;
        color: #856404;
      }

      .order-status-badge.status-1 {
        background: #d1ecf1;
        color: #0c5460;
      }

      .order-status-badge.status-2 {
        background: #cfe2ff;
        color: #084298;
      }

      .order-status-badge.status-3 {
        background: #d1e7dd;
        color: #0f5132;
      }

      .order-status-badge.status-4 {
        background: #f8d7da;
        color: #842029;
      }

      .order-item-body {
        padding: 20px;
      }

      .order-item-goods {
        display: flex;
        align-items: center;
      }

      .order-goods-img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 5px;
        margin-right: 15px;
      }

      .order-goods-info {
        flex: 1;
        min-width: 0;
      }

      .order-goods-title {
        font-weight: 600;
        font-size: 1rem;
        margin-bottom: 8px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }

      .order-goods-seller {
        color: #666;
        font-size: 0.875rem;
      }

      .order-goods-price {
        color: #ff4757;
        font-size: 1.3rem;
        font-weight: bold;
        white-space: nowrap;
        margin-left: 20px;
      }

      .order-item-footer {
        display: flex;
        justify-content: flex-end;
        padding: 15px 20px;
        background: #f8f9fa;
        border-top: 1px solid #e0e0e0;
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

      /* 星级评分样式 */
      .star-rating {
        font-size: 2rem;
        color: #ddd;
        cursor: pointer;
      }

      .star-rating .star-icon {
        transition: color 0.2s;
      }

      .star-rating .star-icon:hover,
      .star-rating .star-icon.active {
        color: #ffc107;
      }

      footer {
        background: #f8f9fa;
        padding: 30px 0;
        text-align: center;
        color: #6c757d;
      }
    </style>
  </head>

  <body>
    <!-- 导航栏 -->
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
              <a class="nav-link active" href="${pageContext.request.contextPath}/orderManage">
                <i class="fas fa-list-alt"></i> 订单管理
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/logistics">
                <i class="fas fa-truck"></i> 物流管理
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/notifications" style="position: relative;">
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
        <h2><i class="fas fa-list-alt"></i> 订单管理</h2>
        <p class="mb-0">管理您的买卖订单</p>
      </div>
    </div>

    <!-- 内容区域 -->
    <section class="content-section">
      <div class="container">
        <!-- 选项卡导航 -->
        <ul class="nav nav-tabs mb-4" role="tablist">
          <li class="nav-item" role="presentation">
            <button class="nav-link active" id="buyer-order-tab" data-bs-toggle="tab"
              data-bs-target="#buyer-order-content" type="button">
              <i class="fas fa-shopping-cart"></i> 我买到的
            </button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="seller-order-tab" data-bs-toggle="tab" data-bs-target="#seller-order-content"
              type="button">
              <i class="fas fa-dollar-sign"></i> 我卖出的
            </button>
          </li>
        </ul>

        <!-- 选项卡内容 -->
        <div class="tab-content">
          <!-- 我买到的选项卡 -->
          <div class="tab-pane fade show active" id="buyer-order-content" role="tabpanel">
            <div class="row">
              <!-- 左侧侧边栏 -->
              <div class="col-lg-3 mb-4">
                <div class="sidebar">
                  <div class="sidebar-header">
                    <i class="fas fa-list"></i> 订单状态
                  </div>
                  <ul class="sidebar-nav">
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link active buyer-order-status-item" data-status="all">
                        <i class="fas fa-th-list"></i> 全部
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link buyer-order-status-item" data-status="0">
                        <i class="fas fa-clock"></i> 待付款
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link buyer-order-status-item" data-status="1">
                        <i class="fas fa-box"></i> 待发货
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link buyer-order-status-item" data-status="2">
                        <i class="fas fa-shipping-fast"></i> 待收货
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link buyer-order-status-item" data-status="3">
                        <i class="fas fa-check-circle"></i> 已完成
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link buyer-order-status-item" data-status="4">
                        <i class="fas fa-times-circle"></i> 已取消
                      </a>
                    </li>
                  </ul>
                </div>
              </div>

              <!-- 右侧订单列表 -->
              <div class="col-lg-9">
                <div class="order-area">
                  <div class="order-header">
                    <h3 class="order-title" id="buyerOrderStatusTitle">
                      <i class="fas fa-clock"></i> 待付款
                    </h3>
                  </div>
                  <div id="buyerOrderList">
                    <div class="empty-state">
                      <i class="fas fa-shopping-cart"></i>
                      <h5 class="text-muted">暂无订单</h5>
                      <p class="text-muted">您还没有任何订单</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 我卖出的选项卡 -->
          <div class="tab-pane fade" id="seller-order-content" role="tabpanel">
            <div class="row">
              <!-- 左侧侧边栏 -->
              <div class="col-lg-3 mb-4">
                <div class="sidebar">
                  <div class="sidebar-header">
                    <i class="fas fa-list"></i> 订单状态
                  </div>
                  <ul class="sidebar-nav">
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link active seller-order-status-item" data-status="all">
                        <i class="fas fa-th-list"></i> 全部
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link seller-order-status-item" data-status="0">
                        <i class="fas fa-clock"></i> 待付款
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link seller-order-status-item" data-status="1">
                        <i class="fas fa-box"></i> 待发货
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link seller-order-status-item" data-status="2">
                        <i class="fas fa-shipping-fast"></i> 待收货
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link seller-order-status-item" data-status="3">
                        <i class="fas fa-check-circle"></i> 已完成
                      </a>
                    </li>
                    <li class="sidebar-nav-item">
                      <a class="sidebar-nav-link seller-order-status-item" data-status="4">
                        <i class="fas fa-times-circle"></i> 已取消
                      </a>
                    </li>
                  </ul>
                </div>
              </div>

              <!-- 右侧订单列表 -->
              <div class="col-lg-9">
                <div class="order-area">
                  <div class="order-header">
                    <h3 class="order-title" id="sellerOrderStatusTitle">
                      <i class="fas fa-clock"></i> 待付款
                    </h3>
                  </div>
                  <div id="sellerOrderList">
                    <div class="empty-state">
                      <i class="fas fa-shopping-cart"></i>
                      <h5 class="text-muted">暂无订单</h5>
                      <p class="text-muted">您还没有任何订单</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 评价模态框 -->
    <div class="modal fade" id="evaluationModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">订单评价</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            <form id="evaluationForm">
              <input type="hidden" id="evaluationOrderId">

              <div class="mb-3">
                <label class="form-label">满意程度</label>
                <div class="star-rating">
                  <i class="fas fa-star star-icon" data-score="1"></i>
                  <i class="fas fa-star star-icon" data-score="2"></i>
                  <i class="fas fa-star star-icon" data-score="3"></i>
                  <i class="fas fa-star star-icon" data-score="4"></i>
                  <i class="fas fa-star star-icon" data-score="5"></i>
                </div>
                <input type="hidden" id="evaluationScore" value="5">
                <small class="text-muted d-block mt-2">点击星星进行评分（1-5星）</small>
              </div>

              <div class="mb-3">
                <label for="evaluationContent" class="form-label">评价内容（可选）</label>
                <textarea class="form-control" id="evaluationContent" rows="4" placeholder="分享您对本次交易的看法..."></textarea>
              </div>
            </form>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
            <button type="button" class="btn btn-primary" onclick="submitEvaluation()">提交评价</button>
          </div>
        </div>
      </div>
    </div>

    <!-- 页脚 -->
    <footer>
      <div class="container">
        <p class="mb-0">© 2025 杭师大二手市场交易与物流配送系统 - 基于SSM框架开发</p>
      </div>
    </footer>

    <!-- 聊天窗口脚本 -->
    <script src="${pageContext.request.contextPath}/static/js/chat-window.js"></script>
    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
      // 初始化聊天窗口
      ChatWindow.init('${pageContext.request.contextPath}');

      // 全局函数用于打开聊天窗口
      window.openChatWindow = function (userId, userName) {
        ChatWindow.open(userId, userName);
      };

      $(document).ready(function () {
        // 加载未读消息数量
        loadUnreadCount();
        setInterval(loadUnreadCount, 30000);

        // 检查是否需要打开评价弹窗
        var urlParams = new URLSearchParams(window.location.search);
        var evaluateOrderId = urlParams.get('evaluate');
        if (evaluateOrderId) {
          // 延迟打开评价弹窗，确保页面加载完成
          setTimeout(function () {
            evaluateOrder(parseInt(evaluateOrderId));
          }, 500);
        }

        // 初始加载买家订单（全部）
        loadBuyerOrders('all');

        // 买家订单状态切换
        $('.buyer-order-status-item').click(function () {
          var status = $(this).data('status');
          $('.buyer-order-status-item').removeClass('active');
          $(this).addClass('active');
          $('#buyerOrderStatusTitle').html($(this).html());
          loadBuyerOrders(status);
        });

        // 卖家订单状态切换
        $('.seller-order-status-item').click(function () {
          var status = $(this).data('status');
          $('.seller-order-status-item').removeClass('active');
          $(this).addClass('active');
          $('#sellerOrderStatusTitle').html($(this).html());
          loadSellerOrders(status);
        });

        // 监听卖家订单选项卡切换
        $('#seller-order-tab').on('shown.bs.tab', function () {
          loadSellerOrders('all');
        });
      });

      // 加载未读消息数量
      function loadUnreadCount() {
        $.ajax({
          url: '${pageContext.request.contextPath}/chat/unreadCount',
          type: 'GET',
          success: function (result) {
            if (result.code === 200 && result.data > 0) {
              $('#navUnreadBadge').show();
            } else {
              $('#navUnreadBadge').hide();
            }
          }
        });
      }

      // 加载买家订单列表
      function loadBuyerOrders(status) {
        // status = 'all' 时不传状态参数，后端返回所有状态的订单
        var requestData = {};
        if (status !== 'all') {
          requestData.status = status;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/order/buyer/list',
          type: 'GET',
          data: requestData,
          success: function (result) {
            if (result.code === 200) {
              var orders = result.data;
              if (orders && orders.length > 0) {
                renderBuyerOrders(orders);
              } else {
                showEmptyState(status, 'buyer');
              }
            } else {
              showEmptyState(status, 'buyer');
            }
          },
          error: function () {
            showEmptyState(status, 'buyer');
          }
        });
      }

      // 加载卖家订单列表
      function loadSellerOrders(status) {
        // status = 'all' 时不传状态参数，后端返回所有状态的订单
        var requestData = {};
        if (status !== 'all') {
          requestData.status = status;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/order/seller/list',
          type: 'GET',
          data: requestData,
          success: function (result) {
            if (result.code === 200) {
              var orders = result.data;
              if (orders && orders.length > 0) {
                renderSellerOrders(orders);
              } else {
                showEmptyState(status, 'seller');
              }
            } else {
              showEmptyState(status, 'seller');
            }
          },
          error: function () {
            showEmptyState(status, 'seller');
          }
        });
      }

      // 渲染买家订单列表
      function renderBuyerOrders(orders) {
        var html = '';
        orders.forEach(function (order) {
          html += '<div class="order-item-card">';
          html += '  <div class="order-item-header">';
          html += '    <span class="text-muted">订单编号：' + order.orderNo + '</span>';
          html += '    <span class="order-status-badge status-' + order.status + '">' + getStatusText(order.status) + '</span>';
          html += '  </div>';
          html += '  <div class="order-item-body">';
          html += '    <div class="order-item-goods">';
          html += '      <img src="${pageContext.request.contextPath}' + (order.goodsImage || '/static/goods/test.jpg') + '" class="order-goods-img" alt="' + order.goodsTitle + '">';
          html += '      <div class="order-goods-info">';
          html += '        <div class="order-goods-title">' + order.goodsTitle + '</div>';
          html += '        <div class="order-goods-seller">卖家：' + order.sellerName + '</div>';
          html += '      </div>';
          html += '      <div class="order-goods-price">¥ ' + parseFloat(order.totalPrice).toFixed(2) + '</div>';
          html += '    </div>';
          html += '  </div>';
          html += '  <div class="order-item-footer">';
          html += '    <button class="btn btn-sm btn-outline-primary" onclick="viewOrderDetail(' + order.id + ')">查看详情</button>';
          html += '    <button class="btn btn-sm btn-info ms-2" onclick="openChat(' + order.sellerId + ', \'' + order.sellerName + '\')">联系卖家</button>';
          html += getBuyerOrderButtons(order);
          html += '  </div>';
          html += '</div>';
        });
        $('#buyerOrderList').html(html);
      }

      // 渲染卖家订单列表
      function renderSellerOrders(orders) {
        var html = '';
        orders.forEach(function (order) {
          html += '<div class="order-item-card">';
          html += '  <div class="order-item-header">';
          html += '    <span class="text-muted">订单编号：' + order.orderNo + '</span>';
          html += '    <span class="order-status-badge status-' + order.status + '">' + getStatusText(order.status) + '</span>';
          html += '  </div>';
          html += '  <div class="order-item-body">';
          html += '    <div class="order-item-goods">';
          html += '      <img src="${pageContext.request.contextPath}' + (order.goodsImage || '/static/goods/test.jpg') + '" class="order-goods-img" alt="' + order.goodsTitle + '">';
          html += '      <div class="order-goods-info">';
          html += '        <div class="order-goods-title">' + order.goodsTitle + '</div>';
          html += '        <div class="order-goods-seller">买家：' + order.buyerName + '</div>';
          html += '      </div>';
          html += '      <div class="order-goods-price">¥ ' + parseFloat(order.totalPrice).toFixed(2) + '</div>';
          html += '    </div>';
          html += '  </div>';
          html += '  <div class="order-item-footer">';
          html += '    <button class="btn btn-sm btn-outline-primary" onclick="viewOrderDetail(' + order.id + ')">查看详情</button>';
          html += '    <button class="btn btn-sm btn-info ms-2" onclick="openChat(' + order.buyerId + ', \'' + order.buyerName + '\')">联系买家</button>';
          html += getSellerOrderButtons(order);
          html += '  </div>';
          html += '</div>';
        });
        $('#sellerOrderList').html(html);
      }

      // 显示空状态
      function showEmptyState(status, type) {
        var statusNames = ['待付款', '待发货', '待收货', '已完成', '已取消'];
        var statusIcons = ['clock', 'box', 'shipping-fast', 'check-circle', 'times-circle'];
        var listId = type === 'buyer' ? '#buyerOrderList' : '#sellerOrderList';

        var emptyTitle, emptyMessage, emptyIcon;

        if (status === 'all') {
          emptyTitle = '暂无订单';
          emptyMessage = '您还没有任何订单';
          emptyIcon = 'shopping-cart';
        } else {
          emptyTitle = '暂无' + statusNames[status] + '订单';
          emptyMessage = '您还没有' + statusNames[status] + '的订单';
          emptyIcon = statusIcons[status];
        }

        $(listId).html(
          '<div class="empty-state">' +
          '  <i class="fas fa-' + emptyIcon + '"></i>' +
          '  <h5 class="text-muted">' + emptyTitle + '</h5>' +
          '  <p class="text-muted">' + emptyMessage + '</p>' +
          '</div>'
        );
      }

      // 获取状态文本
      function getStatusText(status) {
        var statusTexts = ['待付款', '待发货', '待收货', '已完成', '已取消'];
        return statusTexts[status] || '';
      }

      // 获取买家订单操作按钮
      function getBuyerOrderButtons(order) {
        var html = '';
        if (order.status == 0) {
          html += '<button class="btn btn-sm btn-success ms-2" onclick="goToPayOrder(' + order.id + ')">去支付</button>';
          html += '<button class="btn btn-sm btn-danger ms-2" onclick="cancelOrder(' + order.id + ')">取消订单</button>';
        } else if (order.status == 2) {
          html += '<button class="btn btn-sm btn-success ms-2" onclick="confirmReceiveOrder(' + order.id + ')">确认收货</button>';
        } else if (order.status == 3) {
          html += '<button class="btn btn-sm btn-primary ms-2" onclick="evaluateOrder(' + order.id + ')">去评价</button>';
        }
        return html;
      }

      // 获取卖家订单操作按钮
      function getSellerOrderButtons(order) {
        var html = '';
        if (order.status == 1) {
          html += '<button class="btn btn-sm btn-success ms-2" onclick="goToShip(' + order.id + ')">去发货</button>';
        } else if (order.status == 3) {
          html += '<button class="btn btn-sm btn-primary ms-2" onclick="evaluateOrder(' + order.id + ')">去评价</button>';
        }
        return html;
      }

      // 查看订单详情
      function viewOrderDetail(orderId) {
        window.location.href = '${pageContext.request.contextPath}/order/detail/' + orderId;
      }

      // 去支付
      function goToPayOrder(orderId) {
        window.location.href = '${pageContext.request.contextPath}/order/pay/' + orderId;
      }

      // 取消订单
      function cancelOrder(orderId) {
        if (!confirm('确定要取消订单吗？')) {
          return;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/order/cancel',
          type: 'POST',
          data: { orderId: orderId },
          success: function (result) {
            if (result.code === 200) {
              alert('订单已取消');
              var currentStatus = $('.buyer-order-status-item.active').data('status') || 'all';
              loadBuyerOrders(currentStatus);
            } else {
              alert(result.message || '取消失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });
      }

      // 确认收货
      function confirmReceiveOrder(orderId) {
        if (!confirm('确认已收到商品？')) {
          return;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/order/receive',
          type: 'POST',
          data: { orderId: orderId },
          success: function (result) {
            if (result.code === 200) {
              alert('确认收货成功');
              var currentStatus = $('.buyer-order-status-item.active').data('status') || 'all';
              loadBuyerOrders(currentStatus);
            } else {
              alert(result.message || '操作失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });
      }

      // 去发货
      function goToShip(orderId) {
        window.location.href = '${pageContext.request.contextPath}/logistics?orderId=' + orderId;
      }

      // 去评价
      function evaluateOrder(orderId) {
        // 检查是否已评价
        $.ajax({
          url: '${pageContext.request.contextPath}/evaluation/hasEvaluated',
          type: 'GET',
          data: { orderId: orderId },
          success: function (result) {
            if (result.code === 200) {
              if (result.data) {
                alert('您已经评价过此订单了');
              } else {
                // 显示评价模态框
                $('#evaluationOrderId').val(orderId);
                $('#evaluationScore').val(5);
                $('#evaluationContent').val('');
                // 重置星星
                $('.star-icon').removeClass('active');
                $('.star-icon').each(function () {
                  if ($(this).data('score') <= 5) {
                    $(this).addClass('active');
                  }
                });
                $('#evaluationModal').modal('show');
              }
            } else {
              alert(result.message || '检查评价状态失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });
      }

      // 提交评价
      function submitEvaluation() {
        var orderId = $('#evaluationOrderId').val();
        var score = $('#evaluationScore').val();
        var content = $('#evaluationContent').val();

        if (!score || score < 1 || score > 5) {
          alert('请选择评分（1-5星）');
          return;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/evaluation/create',
          type: 'POST',
          data: {
            orderId: orderId,
            score: score,
            content: content
          },
          success: function (result) {
            if (result.code === 200) {
              alert('评价成功');
              $('#evaluationModal').modal('hide');
              // 刷新订单列表
              if ($('.buyer-order-status-item.active').length > 0) {
                loadBuyerOrders(parseInt($('.buyer-order-status-item.active').data('status')));
              }
            } else {
              alert(result.message || '评价失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });
      }

      // 打开聊天窗口
      function openChat(userId, userName) {
        window.openChatWindow(userId, userName);
      }

      // 星级评分交互
      $(document).ready(function () {
        $('.star-icon').on('click', function () {
          var score = $(this).data('score');
          $('#evaluationScore').val(score);

          $('.star-icon').removeClass('active');
          $('.star-icon').each(function () {
            if ($(this).data('score') <= score) {
              $(this).addClass('active');
            }
          });
        });

        $('.star-icon').on('mouseenter', function () {
          var score = $(this).data('score');
          $('.star-icon').each(function () {
            if ($(this).data('score') <= score) {
              $(this).css('color', '#ffc107');
            } else {
              $(this).css('color', '#ddd');
            }
          });
        });

        $('.star-rating').on('mouseleave', function () {
          var currentScore = $('#evaluationScore').val();
          $('.star-icon').each(function () {
            if ($(this).data('score') <= currentScore) {
              $(this).css('color', '#ffc107');
            } else {
              $(this).css('color', '#ddd');
            }
          });
        });
      });
    </script>
  </body>

  </html>