<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 校园二手市场</title>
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

      /* 商品卡片样式（与首页保持一致） */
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

      /* 侧边栏（统一样式） */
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
              <a class="nav-link active" href="${pageContext.request.contextPath}/profile">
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
        <h2><i class="fas fa-user"></i> 个人中心</h2>
        <p class="mb-0">管理您的个人信息</p>
      </div>
    </div>

    <!-- 内容区域 -->
    <section class="content-section">
      <div class="container">
        <!-- 选项卡导航 -->
        <ul class="nav nav-tabs mb-4" role="tablist">
          <li class="nav-item" role="presentation">
            <button class="nav-link active" id="info-tab" data-bs-toggle="tab" data-bs-target="#info-content"
              type="button">
              <i class="fas fa-user-edit"></i> 个人信息
            </button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="collection-tab" data-bs-toggle="tab" data-bs-target="#collection-content"
              type="button">
              <i class="fas fa-heart"></i> 我的收藏
            </button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="evaluation-tab" data-bs-toggle="tab" data-bs-target="#evaluation-content"
              type="button">
              <i class="fas fa-star"></i> 收获评价
            </button>
          </li>
        </ul>

        <!-- 选项卡内容 -->
        <div class="tab-content">
          <!-- 个人信息选项卡 -->
          <div class="tab-pane fade show active" id="info-content" role="tabpanel">
            <div class="row">
              <!-- 左侧：个人信息 -->
              <div class="col-lg-4 mb-4">
                <div class="card shadow-sm">
                  <div class="card-body text-center">
                    <div class="position-relative d-inline-block mb-3">
                      <img id="avatarPreview" src="${pageContext.request.contextPath}/static/avatar/default_avatar.jpg"
                        class="rounded-circle" style="width: 150px; height: 150px; object-fit: cover;" alt="头像">
                      <label for="avatarUpload"
                        class="position-absolute bottom-0 end-0 btn btn-sm btn-primary rounded-circle"
                        style="width: 40px; height: 40px; cursor: pointer;" title="上传头像">
                        <i class="fas fa-camera"></i>
                      </label>
                      <input type="file" id="avatarUpload" accept="image/*" style="display: none;">
                    </div>
                    <h4 id="displayUsername">用户名</h4>
                    <p class="text-muted mb-0"><i class="fas fa-id-card"></i> 学号：<span id="displayStudentId">-</span>
                    </p>
                  </div>
                </div>
              </div>

              <!-- 右侧：详细信息 -->
              <div class="col-lg-8">
                <!-- 基本信息卡片 -->
                <div class="card shadow-sm mb-4">
                  <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-user-edit"></i> 基本信息</h5>
                  </div>
                  <div class="card-body">
                    <form id="profileForm">
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">用户名</label>
                        <div class="col-sm-9">
                          <input type="text" class="form-control" id="username" placeholder="请输入用户名" required>
                        </div>
                      </div>
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">学号</label>
                        <div class="col-sm-9">
                          <input type="text" class="form-control" id="studentId" readonly>
                        </div>
                      </div>
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">手机号</label>
                        <div class="col-sm-9">
                          <input type="text" class="form-control" id="phone" placeholder="请输入手机号" maxlength="11"
                            required>
                        </div>
                      </div>
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">默认收货地址</label>
                        <div class="col-sm-9">
                          <textarea class="form-control" id="address" rows="3" placeholder="请输入默认收货地址"></textarea>
                          <small class="text-muted">示例：宿舍楼A栋301</small>
                        </div>
                      </div>
                      <div class="row">
                        <div class="col-sm-9 offset-sm-3">
                          <div id="profileMsg" class="mb-2"></div>
                          <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> 保存修改
                          </button>
                        </div>
                      </div>
                    </form>
                  </div>
                </div>

                <!-- 修改密码卡片 -->
                <div class="card shadow-sm">
                  <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-key"></i> 修改密码</h5>
                  </div>
                  <div class="card-body">
                    <form id="passwordForm">
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">原密码</label>
                        <div class="col-sm-9">
                          <input type="password" class="form-control" id="oldPassword" placeholder="请输入原密码" required>
                        </div>
                      </div>
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">新密码</label>
                        <div class="col-sm-9">
                          <input type="password" class="form-control" id="newPassword" placeholder="请输入新密码（至少6位）"
                            required>
                        </div>
                      </div>
                      <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">确认新密码</label>
                        <div class="col-sm-9">
                          <input type="password" class="form-control" id="confirmNewPassword" placeholder="请再次输入新密码"
                            required>
                        </div>
                      </div>
                      <div class="row">
                        <div class="col-sm-9 offset-sm-3">
                          <div id="passwordMsg" class="mb-2"></div>
                          <button type="submit" class="btn btn-warning">
                            <i class="fas fa-lock"></i> 修改密码
                          </button>
                        </div>
                      </div>
                    </form>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 我的收藏选项卡 -->
          <div class="tab-pane fade" id="collection-content" role="tabpanel">
            <div class="card shadow-sm">
              <div class="card-header bg-white">
                <h5 class="mb-0"><i class="fas fa-heart"></i> 我的收藏</h5>
              </div>
              <div class="card-body">
                <div class="row" id="collectionList">
                  <div class="col-12 text-center text-muted">
                    <i class="fas fa-spinner fa-spin fa-3x mb-3"></i>
                    <p>加载中...</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 收获评价选项卡 -->
          <div class="tab-pane fade" id="evaluation-content" role="tabpanel">
            <div class="card shadow-sm">
              <div class="card-header bg-white">
                <h5 class="mb-0"><i class="fas fa-star"></i> 收获评价</h5>
              </div>
              <div class="card-body">
                <div id="evaluationList">
                  <div class="text-center py-5">
                    <i class="fas fa-spinner fa-spin fa-3x mb-3"></i>
                    <p>加载中...</p>
                  </div>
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

    <!-- 聊天窗口脚本 -->
    <script src="${pageContext.request.contextPath}/static/js/chat-window.js"></script>

    <script>
      // 初始化聊天窗口
      ChatWindow.init('${pageContext.request.contextPath}');

      // 全局函数用于打开聊天窗口
      window.openChatWindow = function (userId, userName) {
        ChatWindow.open(userId, userName);
      };

      $(document).ready(function () {
        // 加载用户信息
        loadUserInfo();

        // 加载未读消息数量
        loadUnreadCount();
        setInterval(loadUnreadCount, 30000);

        // 监听选项卡切换
        $('#collection-tab').on('shown.bs.tab', function () {
          loadCollectionList();
        });

        // 监听收获评价选项卡
        $('#evaluation-tab').on('shown.bs.tab', function () {
          loadEvaluations();
        });

        // ===== 加载用户信息 =====
        function loadUserInfo() {
          $.ajax({
            url: '${pageContext.request.contextPath}/user/current',
            type: 'GET',
            success: function (result) {
              if (result.code === 200) {
                var user = result.data;
                // 显示用户信息
                $('#displayUsername').text(user.username);
                $('#displayStudentId').text(user.studentId);
                $('#username').val(user.username);
                $('#studentId').val(user.studentId);
                $('#phone').val(user.phone);
                $('#address').val(user.address || '');

                // 显示头像
                var avatarPath = user.avatarPath || '/static/avatar/default_avatar.jpg';
                $('#avatarPreview').attr('src', '${pageContext.request.contextPath}' + avatarPath);
              } else if (result.code === 401) {
                // 未登录，跳转到欢迎页
                window.location.href = '${pageContext.request.contextPath}/welcome';
              }
            },
            error: function () {
              alert('获取用户信息失败');
            }
          });
        }

        // ===== 头像上传 =====
        $('#avatarUpload').change(function () {
          var file = this.files[0];
          if (!file) return;

          // 验证文件类型
          if (!file.type.match('image.*')) {
            alert('请选择图片文件');
            return;
          }

          // 验证文件大小（最大2MB）
          if (file.size > 2 * 1024 * 1024) {
            alert('图片大小不能超过2MB');
            return;
          }

          // 使用FormData上传
          var formData = new FormData();
          formData.append('avatar', file);

          $.ajax({
            url: '${pageContext.request.contextPath}/user/uploadAvatar',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function (result) {
              if (result.code === 200) {
                // 更新头像显示
                $('#avatarPreview').attr('src', '${pageContext.request.contextPath}' + result.data);
                alert('头像上传成功');
              } else {
                alert(result.message);
              }
            },
            error: function () {
              alert('头像上传失败，请稍后重试');
            }
          });
        });

        // ===== 保存个人信息 =====
        $('#profileForm').submit(function (e) {
          e.preventDefault();

          var username = $('#username').val().trim();
          var phone = $('#phone').val().trim();
          var address = $('#address').val().trim();

          // 前端验证
          if (!username) {
            showMessage('profileMsg', 'danger', '用户名不能为空');
            return;
          }

          if (!phone) {
            showMessage('profileMsg', 'danger', '手机号不能为空');
            return;
          }

          if (!/^1[3-9]\d{9}$/.test(phone)) {
            showMessage('profileMsg', 'danger', '手机号格式不正确');
            return;
          }

          // 发送更新请求
          $.ajax({
            url: '${pageContext.request.contextPath}/user/updateProfile',
            type: 'POST',
            data: {
              username: username,
              phone: phone,
              address: address
            },
            success: function (result) {
              if (result.code === 200) {
                showMessage('profileMsg', 'success', '保存成功');
                // 更新显示的用户名
                $('#displayUsername').text(username);
              } else {
                showMessage('profileMsg', 'danger', result.message);
              }
            },
            error: function () {
              showMessage('profileMsg', 'danger', '保存失败，请稍后重试');
            }
          });
        });

        // ===== 修改密码 =====
        $('#passwordForm').submit(function (e) {
          e.preventDefault();

          var oldPassword = $('#oldPassword').val();
          var newPassword = $('#newPassword').val();
          var confirmNewPassword = $('#confirmNewPassword').val();

          // 前端验证
          if (!oldPassword) {
            showMessage('passwordMsg', 'danger', '请输入原密码');
            return;
          }

          if (!newPassword) {
            showMessage('passwordMsg', 'danger', '请输入新密码');
            return;
          }

          if (newPassword.length < 6) {
            showMessage('passwordMsg', 'danger', '新密码至少6位');
            return;
          }

          if (newPassword !== confirmNewPassword) {
            showMessage('passwordMsg', 'danger', '两次密码不一致');
            return;
          }

          // 发送修改密码请求
          $.ajax({
            url: '${pageContext.request.contextPath}/user/updatePassword',
            type: 'POST',
            data: {
              oldPassword: oldPassword,
              newPassword: newPassword
            },
            success: function (result) {
              if (result.code === 200) {
                showMessage('passwordMsg', 'success', '密码修改成功');
                // 清空表单
                $('#passwordForm')[0].reset();
              } else {
                showMessage('passwordMsg', 'danger', result.message);
              }
            },
            error: function () {
              showMessage('passwordMsg', 'danger', '修改失败，请稍后重试');
            }
          });
        });

        // ===== 工具函数：显示消息 =====
        function showMessage(elementId, type, message) {
          var $msg = $('#' + elementId);
          $msg.removeClass('alert-success alert-danger').addClass('alert alert-' + type).text(message).show();
          setTimeout(function () {
            $msg.fadeOut();
          }, 3000);
        }

        // 清除消息
        $('input').focus(function () {
          $('#profileMsg, #passwordMsg').hide();
        });

        // ===== 加载收藏列表 =====
        function loadCollectionList() {
          $.ajax({
            url: '${pageContext.request.contextPath}/goods/myCollections',
            type: 'GET',
            success: function (result) {
              if (result.code === 200) {
                var goodsList = result.data;
                var listDiv = $('#collectionList');

                if (goodsList.length === 0) {
                  listDiv.html('<div class="col-12 text-center text-muted">' +
                    '<i class="fas fa-heart-broken fa-5x mb-3"></i>' +
                    '<p>暂无收藏商品</p>' +
                    '</div>');
                  return;
                }

                // 构建商品卡片列表（与首页样式完全一致）
                var html = '';
                goodsList.forEach(function (goods) {
                  var imgSrc = goods.imageList && goods.imageList.length > 0
                    ? '${pageContext.request.contextPath}' + goods.imageList[0].imgPath
                    : '${pageContext.request.contextPath}/static/goods/test.jpg';

                  html += '<div class="col-lg-3 col-md-4 col-sm-6 mb-4">';
                  html += '  <div class="card h-100 goods-card" onclick="viewGoodsDetail(' + goods.id + ')">';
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
              } else if (result.code === 401) {
                window.location.href = '${pageContext.request.contextPath}/welcome';
              } else {
                $('#collectionList').html('<div class="col-12 text-center text-danger">' +
                  '<i class="fas fa-exclamation-circle fa-3x mb-3"></i>' +
                  '<p>加载失败</p>' +
                  '</div>');
              }
            },
            error: function () {
              $('#collectionList').html('<div class="col-12 text-center text-danger">' +
                '<i class="fas fa-exclamation-circle fa-3x mb-3"></i>' +
                '<p>加载失败，请稍后重试</p>' +
                '</div>');
            }
          });
        }
        // ===== 加载收获评价列表 =====
        function loadEvaluations() {
          $.ajax({
            url: '${pageContext.request.contextPath}/evaluation/received',
            type: 'GET',
            success: function (result) {
              if (result.code === 200) {
                if (result.data && result.data.length > 0) {
                  renderEvaluations(result.data);
                } else {
                  showEmptyEvaluations();
                }
              } else {
                showEmptyEvaluations();
              }
            },
            error: function () {
              $('#evaluationList').html(
                '<div class="text-center py-5">' +
                '  <i class="fas fa-exclamation-circle" style="font-size: 4rem; color: #ff4757;"></i>' +
                '  <h5 class="text-muted mt-3">加载失败</h5>' +
                '  <p class="text-muted">请稍后重试</p>' +
                '</div>'
              );
            }
          });
        }

        function renderEvaluations(evaluations) {
          var html = '';
          evaluations.forEach(function (evaluation) {
            html += '<div class="card mb-3">';
            html += '  <div class="card-body">';
            html += '    <div class="d-flex align-items-start">';

            // 评价人头像
            var avatarPath = evaluation.evaluatorAvatar || '/static/avatar/default_avatar.jpg';
            html += '      <img src="${pageContext.request.contextPath}' + avatarPath + '" ';
            html += '           class="rounded-circle me-3" style="width: 50px; height: 50px; object-fit: cover;" alt="头像">';

            html += '      <div class="flex-grow-1">';
            html += '        <div class="d-flex justify-content-between align-items-start mb-2">';
            html += '          <div>';
            html += '            <h6 class="mb-1">' + (evaluation.evaluatorName || '匿名用户') + '</h6>';
            html += '            <small class="text-muted">';
            html += '              <i class="fas fa-box me-1"></i>' + (evaluation.goodsTitle || '商品');
            if (evaluation.orderNo) {
              html += ' · 订单号：' + evaluation.orderNo;
            }
            html += '            </small>';
            html += '          </div>';

            // 星级评分
            html += '          <div class="text-warning">';
            for (var i = 1; i <= 5; i++) {
              if (i <= evaluation.score) {
                html += '<i class="fas fa-star"></i>';
              } else {
                html += '<i class="far fa-star"></i>';
              }
            }
            html += '          </div>';
            html += '        </div>';

            // 评价内容
            if (evaluation.content && evaluation.content.trim()) {
              html += '        <p class="mb-2">' + evaluation.content + '</p>';
            }

            // 评价时间
            if (evaluation.createTime) {
              html += '        <small class="text-muted">';
              html += '          <i class="fas fa-clock me-1"></i>' + formatDateTime(evaluation.createTime);
              html += '        </small>';
            }

            html += '      </div>';
            html += '    </div>';
            html += '  </div>';
            html += '</div>';
          });

          $('#evaluationList').html(html);
        }

        function showEmptyEvaluations() {
          $('#evaluationList').html(
            '<div class="text-center py-5">' +
            '  <i class="fas fa-star" style="font-size: 4rem; color: #ddd;"></i>' +
            '  <h5 class="text-muted mt-3">暂无评价</h5>' +
            '  <p class="text-muted">您还没有收到任何评价</p>' +
            '</div>'
          );
        }

        // 格式化日期时间
        function formatDateTime(dateTimeStr) {
          if (!dateTimeStr) return '';
          var date = new Date(dateTimeStr);
          var year = date.getFullYear();
          var month = String(date.getMonth() + 1).padStart(2, '0');
          var day = String(date.getDate()).padStart(2, '0');
          var hours = String(date.getHours()).padStart(2, '0');
          var minutes = String(date.getMinutes()).padStart(2, '0');
          return year + '-' + month + '-' + day + ' ' + hours + ':' + minutes;
        }
      });

      // 查看商品详情（全局函数）
      function viewGoodsDetail(id) {
        window.location.href = '${pageContext.request.contextPath}/goods/detail/' + id;
      }

      // 格式化日期（全局函数）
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