<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>物流管理 - 校园二手市场</title>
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

      /* 物流卡片样式 */
      .logistics-card {
        background: white;
        border: 1px solid #e0e0e0;
        border-radius: 12px;
        margin-bottom: 24px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        transition: all 0.3s;
      }

      .logistics-card:hover {
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
      }

      .logistics-card-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 16px 20px;
        background: #f8f9fa;
        border-bottom: 1px solid #e0e0e0;
      }

      .order-info-text {
        color: #666;
        font-size: 0.9rem;
      }

      .logistics-card-body {
        padding: 24px;
      }

      /* 商品信息区域 */
      .goods-section {
        display: flex;
        align-items: center;
        margin-bottom: 24px;
        padding-bottom: 20px;
        border-bottom: 1px solid #f0f0f0;
      }

      .goods-image {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        margin-right: 16px;
      }

      .goods-info {
        flex: 1;
        min-width: 0;
      }

      .goods-title {
        font-weight: 600;
        font-size: 1rem;
        margin-bottom: 8px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }

      .goods-meta {
        color: #666;
        font-size: 0.875rem;
        margin-bottom: 4px;
      }

      .goods-price {
        color: #ff4757;
        font-size: 1.2rem;
        font-weight: bold;
        white-space: nowrap;
        margin-left: 16px;
      }

      /* 物流进度条样式 */
      .logistics-progress {
        margin: 24px 0;
      }

      .progress-steps {
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: relative;
        margin-bottom: 16px;
      }

      .progress-line {
        position: absolute;
        top: 20px;
        left: 0;
        right: 0;
        height: 3px;
        background: #e0e0e0;
        z-index: 0;
      }

      .progress-line-fill {
        position: absolute;
        top: 0;
        left: 0;
        height: 100%;
        background: #667eea;
        transition: width 0.5s ease;
      }

      .progress-step {
        display: flex;
        flex-direction: column;
        align-items: center;
        position: relative;
        z-index: 1;
        flex: 1;
      }

      .step-icon {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: #e0e0e0;
        color: #999;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.2rem;
        margin-bottom: 8px;
        transition: all 0.3s;
        border: 3px solid white;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      }

      .progress-step.active .step-icon {
        background: #667eea;
        color: white;
      }

      .progress-step.completed .step-icon {
        /* 已到达状态统一使用蓝色，与active保持一致 */
        background: #667eea;
        color: white;
      }

      .step-label {
        font-size: 0.875rem;
        color: #999;
        font-weight: 500;
        text-align: center;
      }

      .progress-step.active .step-label,
      .progress-step.completed .step-label {
        color: #333;
        font-weight: 600;
      }

      /* 快递提示框 */
      .express-notice {
        background: #fff3cd;
        border: 1px solid #ffc107;
        border-radius: 8px;
        padding: 16px;
        margin: 20px 0;
        display: flex;
        align-items: start;
      }

      .express-notice i {
        color: #ffc107;
        font-size: 1.5rem;
        margin-right: 12px;
        margin-top: 2px;
      }

      .express-notice-content {
        flex: 1;
      }

      .express-notice-title {
        font-weight: 600;
        margin-bottom: 8px;
        color: #856404;
      }

      .express-info {
        color: #856404;
        font-size: 0.9rem;
        line-height: 1.6;
      }

      .express-link {
        color: #667eea;
        text-decoration: none;
        font-weight: 500;
      }

      .express-link:hover {
        text-decoration: underline;
      }

      /* 操作按钮区域 */
      .action-buttons {
        display: flex;
        justify-content: flex-end;
        gap: 12px;
        padding-top: 16px;
        border-top: 1px solid #f0f0f0;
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
              <a class="nav-link" href="${pageContext.request.contextPath}/orderManage">
                <i class="fas fa-list-alt"></i> 订单管理
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link active" href="${pageContext.request.contextPath}/logistics">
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
        <h2><i class="fas fa-truck"></i> 物流管理</h2>
        <p class="mb-0">查看和跟踪您的物流信息</p>
      </div>
    </div>

    <!-- 内容区域 -->
    <section class="content-section">
      <div class="container">
        <!-- 选项卡导航 -->
        <ul class="nav nav-tabs mb-4" role="tablist">
          <li class="nav-item" role="presentation">
            <button class="nav-link active" id="send-tab" data-bs-toggle="tab" data-bs-target="#send-content"
              type="button">
              <i class="fas fa-shipping-fast"></i> 寄发物流
            </button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="receive-tab" data-bs-toggle="tab" data-bs-target="#receive-content"
              type="button">
              <i class="fas fa-box-open"></i> 查收物流
            </button>
          </li>
        </ul>

        <!-- 选项卡内容 -->
        <div class="tab-content">
          <!-- 寄发物流选项卡 -->
          <div class="tab-pane fade show active" id="send-content" role="tabpanel">
            <div id="sendLogisticsList">
              <div class="empty-state">
                <i class="fas fa-shipping-fast"></i>
                <h5 class="text-muted">暂无待发货订单</h5>
                <p class="text-muted">您还没有需要发货的订单</p>
              </div>
            </div>
          </div>

          <!-- 查收物流选项卡 -->
          <div class="tab-pane fade" id="receive-content" role="tabpanel">
            <div id="receiveLogisticsList">
              <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h5 class="text-muted">暂无待收货订单</h5>
                <p class="text-muted">您还没有需要查收的订单</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 页脚 -->
    <footer>
      <div class="container">
        <p class="mb-0">© 2025 杭师大二手市场交易与物流配送系统 - 基于SSM框架开发</p>
      </div>
    </footer>

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
      $(document).ready(function () {
        // 加载未读消息数量
        loadUnreadCount();
        setInterval(loadUnreadCount, 30000);

        // 加载待发货订单
        loadSendLogistics();

        // 监听查收物流选项卡
        $('#receive-tab').on('shown.bs.tab', function () {
          loadReceiveLogistics();
        });

        // 检查URL参数，如果有orderId，自动切换到对应订单
        var urlParams = new URLSearchParams(window.location.search);
        var orderId = urlParams.get('orderId');
        if (orderId) {
          // 可以在这里添加高亮显示指定订单的逻辑
        }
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

      // 加载寄发物流列表（卖家的待发货和待收货订单）
      function loadSendLogistics() {
        $.ajax({
          url: '${pageContext.request.contextPath}/order/seller/logisticsList',
          type: 'GET',
          success: function (result) {
            if (result.code === 200) {
              var orders = result.data;
              if (orders && orders.length > 0) {
                renderSendOrders(orders);
              } else {
                showEmptyState('send');
              }
            } else {
              showEmptyState('send');
            }
          },
          error: function () {
            showEmptyState('send');
          }
        });
      }

      // 加载查收物流列表（买家的待收货订单）
      function loadReceiveLogistics() {
        $.ajax({
          url: '${pageContext.request.contextPath}/order/buyer/list',
          type: 'GET',
          data: { status: 2 }, // 状态为2：待收货
          success: function (result) {
            if (result.code === 200) {
              var orders = result.data;
              if (orders && orders.length > 0) {
                renderReceiveOrders(orders);
              } else {
                showEmptyState('receive');
              }
            } else {
              showEmptyState('receive');
            }
          },
          error: function () {
            showEmptyState('receive');
          }
        });
      }

      // 渲染寄发物流订单列表（卖家视图）
      function renderSendOrders(orders) {
        var html = '';
        orders.forEach(function (order) {
          html += buildLogisticsCard(order, 'seller');
        });
        $('#sendLogisticsList').html(html);
      }

      // 渲染查收物流订单列表（买家视图）
      function renderReceiveOrders(orders) {
        var html = '';
        orders.forEach(function (order) {
          html += buildLogisticsCard(order, 'buyer');
        });
        $('#receiveLogisticsList').html(html);
      }

      // 构建物流卡片HTML
      function buildLogisticsCard(order, role) {
        var html = '<div class="logistics-card">';

        // 卡片头部
        html += '  <div class="logistics-card-header">';
        html += '    <span class="order-info-text">订单编号：' + order.orderNo + '</span>';
        if (role === 'seller') {
          html += '    <span class="order-info-text">买家：' + order.buyerName + '</span>';
        } else {
          html += '    <span class="order-info-text">卖家：' + order.sellerName + '</span>';
        }
        html += '  </div>';

        // 卡片主体
        html += '  <div class="logistics-card-body">';

        // 商品信息
        html += '    <div class="goods-section">';
        html += '      <img src="${pageContext.request.contextPath}' + (order.goodsImage || '/static/goods/test.jpg') + '" class="goods-image" alt="' + order.goodsTitle + '">';
        html += '      <div class="goods-info">';
        html += '        <div class="goods-title">' + order.goodsTitle + '</div>';
        html += '        <div class="goods-meta">订单金额：<span style="color:#ff4757;font-weight:600;">¥' + parseFloat(order.totalPrice).toFixed(2) + '</span></div>';
        if (order.deliveryType === 1) {
          html += '        <div class="goods-meta"><i class="fas fa-truck"></i> 自配送</div>';
        } else if (order.deliveryType === 2) {
          html += '        <div class="goods-meta"><i class="fas fa-box"></i> 寄快递</div>';
        }
        html += '      </div>';
        html += '    </div>';

        // 物流信息区域（先判断订单状态，再判断发货方式）
        if (order.status === 1) {
          // 待发货状态：显示发货按钮
          html += '    <div class="action-buttons">';
          html += '      <button class="btn btn-primary" onclick="goToShipConfirm(' + order.id + ')">';
          html += '        <i class="fas fa-shipping-fast"></i> 去发货';
          html += '      </button>';
          html += '    </div>';
        } else if (order.status === 2) {
          // 待收货状态：根据发货方式显示不同内容
          if (order.deliveryType === 1) {
            // 自配送：显示进度条
            html += buildSelfDeliveryProgress(order, role);
          } else if (order.deliveryType === 2) {
            // 快递：显示快递信息提示
            html += buildExpressNotice(order, role);
          }
        }

        html += '  </div>';
        html += '</div>';

        return html;
      }

      // 构建自配送进度条
      function buildSelfDeliveryProgress(order, role) {
        var logisticsStatus = order.logisticsStatus || 1; // 自配送发货后直接是配送中状态
        var progressPercent = 0;

        // 自配送发货后直接进入配送中（status=1），不会有待配送（status=0）状态
        if (logisticsStatus === 1) progressPercent = 50;
        else if (logisticsStatus === 2) progressPercent = 100;

        var html = '<div class="logistics-progress">';
        html += '  <div class="progress-steps">';
        html += '    <div class="progress-line">';
        html += '      <div class="progress-line-fill" style="width: ' + progressPercent + '%"></div>';
        html += '    </div>';

        // 已发货（自配送发货后此步骤已完成）
        var step1Class = logisticsStatus >= 1 ? 'completed' : '';
        html += '    <div class="progress-step ' + step1Class + '">';
        html += '      <div class="step-icon"><i class="fas fa-check"></i></div>';
        html += '      <div class="step-label">已发货</div>';
        html += '    </div>';

        // 配送中
        var step2Class = logisticsStatus >= 1 ? (logisticsStatus === 1 ? 'active' : 'completed') : '';
        html += '    <div class="progress-step ' + step2Class + '">';
        html += '      <div class="step-icon"><i class="fas fa-truck"></i></div>';
        html += '      <div class="step-label">配送中</div>';
        html += '    </div>';

        // 已送达
        var step3Class = logisticsStatus >= 2 ? 'completed' : '';
        html += '    <div class="progress-step ' + step3Class + '">';
        html += '      <div class="step-icon"><i class="fas fa-check-circle"></i></div>';
        html += '      <div class="step-label">已送达</div>';
        html += '    </div>';

        html += '  </div>';
        html += '</div>';

        // 操作按钮
        html += '<div class="action-buttons">';
        if (role === 'seller') {
          // 自配送发货后直接进入配送中（status=1），不会有待配送（status=0）状态
          if (logisticsStatus === 1) {
            html += '  <button class="btn btn-success" onclick="confirmDelivered(' + order.id + ')">';
            html += '    <i class="fas fa-check-circle"></i> 确认送达';
            html += '  </button>';
          } else if (logisticsStatus === 2) {
            html += '  <span class="text-success"><i class="fas fa-check-circle"></i> 已完成配送</span>';
          }
        } else {
          // 买家视图
          if (logisticsStatus === 2 && order.status === 2) {
            html += '  <button class="btn btn-success" onclick="confirmReceive(' + order.id + ')">';
            html += '    <i class="fas fa-check"></i> 确认收货';
            html += '  </button>';
          }
        }
        html += '</div>';

        return html;
      }

      // 构建快递信息提示
      function buildExpressNotice(order, role) {
        var html = '<div class="express-notice">';
        html += '  <i class="fas fa-info-circle"></i>';
        html += '  <div class="express-notice-content">';
        html += '    <div class="express-notice-title">快递发货</div>';
        html += '    <div class="express-info">';
        if (order.expressCompany && order.expressNo) {
          html += '      <div><strong>快递公司：</strong>' + order.expressCompany + '</div>';
          html += '      <div><strong>快递单号：</strong>' + order.expressNo + '</div>';
          html += '      <div style="margin-top: 8px;">请前往对应快递公司官网或使用 ';
          html += '      <a href="https://www.kuaidi100.com/chaxun?nu=' + order.expressNo + '" target="_blank" class="express-link">快递100</a> 查询物流信息</div>';
        } else {
          html += '      卖家选择了快递发货方式，快递信息将在发货后显示。';
        }
        html += '    </div>';
        html += '  </div>';
        html += '</div>';

        // 只有买家可以确认收货
        if (role === 'buyer' && order.status === 2) {
          html += '<div class="action-buttons">';
          html += '  <button class="btn btn-success" onclick="confirmReceive(' + order.id + ')">';
          html += '    <i class="fas fa-check"></i> 确认收货';
          html += '  </button>';
          html += '</div>';
        }

        return html;
      }

      // 显示空状态
      function showEmptyState(type) {
        var listId = type === 'send' ? '#sendLogisticsList' : '#receiveLogisticsList';
        var icon = type === 'send' ? 'shipping-fast' : 'box-open';
        var text = type === 'send' ? '待发货' : '待收货';

        $(listId).html(
          '<div class="empty-state">' +
          '  <i class="fas fa-' + icon + '"></i>' +
          '  <h5 class="text-muted">暂无' + text + '订单</h5>' +
          '  <p class="text-muted">您还没有需要' + (type === 'send' ? '发货' : '查收') + '的订单</p>' +
          '</div>'
        );
      }

      // 去发货确认页面
      function goToShipConfirm(orderId) {
        window.location.href = '${pageContext.request.contextPath}/order/shipConfirm/' + orderId;
      }

      // 确认送达（自配送订单）
      function confirmDelivered(orderId) {
        if (!confirm('确认商品已送达？')) {
          return;
        }

        $.ajax({
          url: '${pageContext.request.contextPath}/order/confirmDelivered',
          type: 'POST',
          data: { orderId: orderId },
          success: function (result) {
            if (result.code === 200) {
              alert('确认送达成功');
              loadSendLogistics();
            } else {
              alert(result.message || '操作失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });

      }

      // 确认收货
      function confirmReceive(orderId) {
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
              loadReceiveLogistics();
            } else {
              alert(result.message || '操作失败');
            }
          },
          error: function () {
            alert('请求失败');
          }
        });
      }
    </script>
  </body>

  </html>