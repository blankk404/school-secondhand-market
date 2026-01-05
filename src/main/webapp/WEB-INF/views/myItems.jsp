<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的闲置 - 校园二手市场</title>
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
        min-height: 70vh;
      }

      /* 侧边栏样式 */
      .sidebar {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        padding: 0;
        overflow: hidden;
      }

      .sidebar-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 20px;
        font-weight: bold;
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

      /* 商品列表区域 */
      .goods-area {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        padding: 30px;
        min-height: 500px;
      }

      .goods-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        padding-bottom: 20px;
        border-bottom: 2px solid #f0f0f0;
      }

      .goods-title {
        font-size: 1.5rem;
        font-weight: bold;
        color: #333;
      }

      .goods-list {
        display: none;
      }

      .goods-list.active {
        display: block;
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

      /* 商品卡片样式 */
      .goods-card {
        cursor: pointer;
        transition: all 0.3s;
        border: none;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      }

      .goods-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
      }

      .goods-card-img {
        height: 280px;
        object-fit: cover;
      }

      .goods-card-title {
        font-size: 1rem;
        font-weight: bold;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }

      .goods-price {
        color: #ff4757;
        font-size: 1.3rem;
        font-weight: bold;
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
              <a class="nav-link active" href="${pageContext.request.contextPath}/myItems">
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
        <h2><i class="fas fa-box"></i> 我的闲置</h2>
        <p class="mb-0">管理您发布的闲置物品</p>
      </div>
    </div>

    <!-- 内容区域 -->
    <section class="content-section">
      <div class="container">
        <div class="row">
          <!-- 左侧侧边栏 -->
          <div class="col-lg-3 mb-4">
            <div class="sidebar">
              <div class="sidebar-header">
                <i class="fas fa-list"></i> 商品分类
              </div>
              <ul class="sidebar-nav">
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link active" data-category="on-sale">
                    <i class="fas fa-shopping-cart"></i> 在售商品
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="off-shelf">
                    <i class="fas fa-archive"></i> 已下架商品
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="sold">
                    <i class="fas fa-check-circle"></i> 已售出商品
                  </a>
                </li>
              </ul>
            </div>
          </div>

          <!-- 右侧商品列表区域 -->
          <div class="col-lg-9">
            <div class="goods-area">
              <!-- 头部：标题和发布按钮 -->
              <div class="goods-header">
                <h3 class="goods-title" id="currentCategoryTitle">
                  <i class="fas fa-shopping-cart"></i> 在售商品
                </h3>
                <button class="btn btn-primary" onclick="publishGoods()">
                  <i class="fas fa-plus"></i> 发布新商品
                </button>
              </div>

              <!-- 在售商品列表 -->
              <div class="goods-list active" id="on-sale-list">
                <div class="empty-state">
                  <i class="fas fa-shopping-cart"></i>
                  <h5 class="text-muted">暂无在售商品</h5>
                  <p class="text-muted">点击"发布新商品"按钮开始发布您的闲置物品</p>
                </div>
              </div>

              <!-- 已下架商品列表 -->
              <div class="goods-list" id="off-shelf-list">
                <div class="empty-state">
                  <i class="fas fa-archive"></i>
                  <h5 class="text-muted">暂无已下架商品</h5>
                  <p class="text-muted">您下架的商品将显示在这里</p>
                </div>
              </div>

              <!-- 已售出商品列表 -->
              <div class="goods-list" id="sold-list">
                <div class="empty-state">
                  <i class="fas fa-check-circle"></i>
                  <h5 class="text-muted">暂无已售出商品</h5>
                  <p class="text-muted">您已售出的商品将显示在这里</p>
                </div>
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

        // 分类标签切换功能
        $('.sidebar-nav-link').click(function () {
          // 移除所有active类
          $('.sidebar-nav-link').removeClass('active');
          $('.goods-list').removeClass('active');

          // 给当前点击的添加active类
          $(this).addClass('active');

          // 获取分类标识
          var category = $(this).data('category');

          // 显示对应的商品列表
          $('#' + category + '-list').addClass('active');

          // 更新标题
          var icon = $(this).find('i').attr('class');
          var title = $(this).text().trim();
          $('#currentCategoryTitle').html('<i class="' + icon + '"></i> ' + title);
        });
      });

      // 加载商品列表
      function loadGoodsList(status) {
        $.ajax({
          url: '${pageContext.request.contextPath}/goods/myList',
          type: 'GET',
          data: { status: status },
          success: function (result) {
            if (result.code === 200) {
              var goodsList = result.data;
              var category = $('.sidebar-nav-link.active').data('category');
              var listDiv = $('#' + category + '-list');

              if (goodsList.length === 0) {
                // 保持空状态显示
                return;
              }

              // 构建商品卡片列表
              var html = '<div class="row">';
              goodsList.forEach(function (goods) {
                var imgSrc = goods.imageList && goods.imageList.length > 0
                  ? '${pageContext.request.contextPath}' + goods.imageList[0].imgPath
                  : '${pageContext.request.contextPath}/static/goods/test.jpg';

                html += '<div class="col-md-4 col-sm-6 mb-4">';
                html += '  <div class="card h-100 goods-card" onclick="viewDetail(' + goods.id + ')">';
                html += '    <img src="' + imgSrc + '" class="card-img-top goods-card-img" alt="' + goods.goodsTitle + '">';
                html += '    <div class="card-body">';
                html += '      <h5 class="card-title goods-card-title">' + goods.goodsTitle + '</h5>';
                html += '      <p class="card-text">';
                html += '        <span class="goods-price">¥ ' + goods.price + '</span>';
                html += '      </p>';
                html += '      <div class="d-flex justify-content-between">';
                html += '        <small class="text-muted">' + goods.categoryName + '</small>';
                html += '        <small class="text-muted">' + formatDate(goods.createTime) + '</small>';
                html += '      </div>';
                html += '    </div>';
                html += '  </div>';
                html += '</div>';
              });
              html += '</div>';

              listDiv.html(html);
            }
          }
        });
      }

      // 初始加载在售商品
      loadGoodsList(1);

      // 切换分类时加载对应商品
      $('.sidebar-nav-link').click(function () {
        var category = $(this).data('category');
        var status = null;
        if (category === 'on-sale') status = 1;
        else if (category === 'off-shelf') status = 3;
        else if (category === 'sold') status = 2;

        loadGoodsList(status);
      });

      // 发布新商品
      function publishGoods() {
        window.location.href = '${pageContext.request.contextPath}/goods/publish';
      }

      // 查看商品详情
      function viewDetail(id) {
        window.location.href = '${pageContext.request.contextPath}/goods/detail/' + id;
      }

      // 格式化日期
      function formatDate(timestamp) {
        var date = new Date(timestamp);
        return date.getFullYear() + '-' +
          String(date.getMonth() + 1).padStart(2, '0') + '-' +
          String(date.getDate()).padStart(2, '0');
      }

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
    </script>
  </body>

  </html>