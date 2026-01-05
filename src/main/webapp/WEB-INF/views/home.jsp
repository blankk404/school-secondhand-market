<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>首页 - 校园二手市场</title>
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
        padding: 60px 0;
        min-height: 60vh;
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
        font-size: 1.1rem;
        font-weight: bold;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }

      .goods-price {
        color: #ff4757;
        font-size: 1.5rem;
        font-weight: bold;
      }

      /* 侧边栏 */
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

      /* 搜索框 */
      .search-box {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        padding: 20px;
      }

      .search-box .form-control {
        border-radius: 25px 0 0 25px;
        border: 1px solid #ddd;
      }

      .search-box .btn {
        border-radius: 0 25px 25px 0;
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
              <a class="nav-link active" href="${pageContext.request.contextPath}/home">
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
        <h2><i class="fas fa-store"></i> 好物广场</h2>
        <p class="mb-0">高性价比优选</p>
      </div>
    </div>

    <!-- 商品展示区域 -->
    <section class="content-section">
      <div class="container">
        <div class="row">
          <!-- 左侧：分类侧边栏 -->
          <div class="col-lg-2 mb-4">
            <div class="sidebar">
              <div class="sidebar-header">
                <i class="fas fa-list"></i> 商品分类
              </div>
              <ul class="sidebar-nav">
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link active" data-category="0" onclick="filterByCategory(0)">
                    <i class="fas fa-th"></i> 全部
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="1" onclick="filterByCategory(1)">
                    <i class="fas fa-book"></i> 学习资料
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="2" onclick="filterByCategory(2)">
                    <i class="fas fa-laptop"></i> 电子产品
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="3" onclick="filterByCategory(3)">
                    <i class="fas fa-home"></i> 生活用品
                  </a>
                </li>
                <li class="sidebar-nav-item">
                  <a class="sidebar-nav-link" data-category="4" onclick="filterByCategory(4)">
                    <i class="fas fa-tshirt"></i> 服装饰品
                  </a>
                </li>
              </ul>
            </div>
          </div>

          <!-- 右侧：商品列表 -->
          <div class="col-lg-10">
            <!-- 标题和搜索框在同一行 -->
            <div class="d-flex justify-content-between align-items-center mb-4">
              <h2 class="mb-0"><i class="fas fa-fire"></i> 热门商品</h2>
              <div class="search-box" style="box-shadow: none; padding: 0; width: 400px;">
                <div class="input-group">
                  <input type="text" class="form-control" id="searchKeyword" placeholder="搜索商品标题...">
                  <button class="btn btn-primary" type="button" onclick="searchGoods()">
                    <i class="fas fa-search"></i> 搜索
                  </button>
                </div>
              </div>
            </div>

            <div class="row" id="goodsList">
              <div class="col-12 text-center text-muted">
                <i class="fas fa-spinner fa-spin fa-3x mb-3"></i>
                <p>加载中...</p>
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
      var currentCategory = 0;
      var currentKeyword = '';

      $(document).ready(function () {
        // 加载商品列表
        loadGoodsList();

        // 搜索框回车搜索
        $('#searchKeyword').keypress(function (e) {
          if (e.which === 13) {
            searchGoods();
          }
        });

        // 加载未读消息数量
        loadUnreadCount();
        // 定时刷新未读消息数（每30秒）
        setInterval(loadUnreadCount, 30000);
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

      // 按分类筛选
      function filterByCategory(categoryId) {
        currentCategory = categoryId;
        currentKeyword = '';
        $('#searchKeyword').val('');

        // 更新侧边栏状态
        $('.sidebar-nav-link').removeClass('active');
        $('.sidebar-nav-link[data-category="' + categoryId + '"]').addClass('active');

        loadGoodsList();
      }

      // 搜索商品
      function searchGoods() {
        currentKeyword = $('#searchKeyword').val().trim();
        loadGoodsList();
      }

      function loadGoodsList() {
        $.ajax({
          url: '${pageContext.request.contextPath}/goods/search',
          type: 'GET',
          data: {
            categoryId: currentCategory || null,
            keyword: currentKeyword || null
          },
          success: function (result) {
            if (result.code === 200) {
              var goodsList = result.data;
              var listDiv = $('#goodsList');

              if (goodsList.length === 0) {
                listDiv.html('<div class="col-12 text-center text-muted">' +
                  '<i class="fas fa-box-open fa-3x mb-3"></i>' +
                  '<p>暂无商品信息</p>' +
                  '</div>');
                return;
              }

              // 构建商品卡片列表
              var html = '';
              goodsList.forEach(function (goods) {
                var imgSrc = goods.imageList && goods.imageList.length > 0
                  ? '${pageContext.request.contextPath}' + goods.imageList[0].imgPath
                  : '${pageContext.request.contextPath}/static/goods/test.jpg';

                html += '<div class="col-lg-3 col-md-4 col-sm-6 mb-4">';
                html += '  <div class="card h-100 goods-card" onclick="viewDetail(' + goods.id + ')">';
                html += '    <img src="' + imgSrc + '" class="card-img-top goods-card-img" alt="' + goods.goodsTitle + '">';
                html += '    <div class="card-body">';
                html += '      <h5 class="card-title goods-card-title">' + goods.goodsTitle + '</h5>';
                html += '      <p class="card-text">';
                html += '        <span class="goods-price">¥ ' + goods.price + '</span>';
                html += '      </p>';
                html += '      <div class="d-flex justify-content-between">';
                html += '        <small class="text-muted"><i class="fas fa-tag"></i> ' + goods.categoryName + '</small>';
                html += '        <small class="text-muted">' + formatDate(goods.createTime) + '</small>';
                html += '      </div>';
                html += '    </div>';
                html += '  </div>';
                html += '</div>';
              });

              listDiv.html(html);
            } else {
              $('#goodsList').html('<div class="col-12 text-center text-danger">' +
                '<i class="fas fa-exclamation-circle fa-3x mb-3"></i>' +
                '<p>加载失败，请刷新重试</p>' +
                '</div>');
            }
          },
          error: function () {
            $('#goodsList').html('<div class="col-12 text-center text-danger">' +
              '<i class="fas fa-exclamation-circle fa-3x mb-3"></i>' +
              '<p>加载失败，请刷新重试</p>' +
              '</div>');
          }
        });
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
    </script>
  </body>

  </html>