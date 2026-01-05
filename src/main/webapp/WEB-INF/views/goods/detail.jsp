<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html lang="zh-CN">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${goods.goodsTitle} - 校园二手市场</title>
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

          .content-section {
            padding: 40px 0;
          }

          .goods-detail-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            padding: 30px;
          }

          .goods-image-main {
            width: 100%;
            height: 400px;
            object-fit: contain;
            border-radius: 10px;
            background: #f8f9fa;
          }

          .goods-image-thumbs {
            display: flex;
            gap: 10px;
            margin-top: 15px;
            flex-wrap: wrap;
          }

          .goods-image-thumb {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 5px;
            cursor: pointer;
            border: 2px solid transparent;
            transition: all 0.3s;
          }

          .goods-image-thumb:hover,
          .goods-image-thumb.active {
            border-color: #667eea;
          }

          .price-section {
            margin: 20px 0;
          }

          .current-price {
            font-size: 2rem;
            color: #ff4757;
            font-weight: bold;
          }

          .original-price {
            font-size: 1.2rem;
            color: #999;
            text-decoration: line-through;
            margin-left: 10px;
          }

          .goods-info-item {
            padding: 15px 0;
            border-bottom: 1px solid #f0f0f0;
          }

          .goods-info-item:last-child {
            border-bottom: none;
          }

          .goods-info-label {
            font-weight: bold;
            color: #666;
            width: 100px;
            display: inline-block;
          }

          .btn-collection {
            position: relative;
          }

          .btn-collection.collected {
            background: #ff4757;
            border-color: #ff4757;
            color: white;
          }

          /* 评论区样式 */
          .comment-section {
            margin-top: 30px;
          }

          .comment-item {
            padding: 20px;
            border-radius: 10px;
            background: #f8f9fa;
            margin-bottom: 15px;
          }

          .comment-header {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
          }

          .comment-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            margin-right: 10px;
          }

          .comment-user {
            font-weight: bold;
          }

          .comment-time {
            font-size: 0.9rem;
            color: #999;
            margin-left: auto;
          }

          .comment-content {
            margin-left: 50px;
          }

          .reply-list {
            margin-left: 50px;
            margin-top: 15px;
          }

          .reply-item {
            padding: 15px;
            background: white;
            border-radius: 5px;
            margin-bottom: 10px;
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
                  <a class="nav-link" href="${pageContext.request.contextPath}/notifications"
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

        <!-- 内容区域 -->
        <section class="content-section">
          <div class="container">
            <div class="row">
              <!-- 左侧：商品图片 -->
              <div class="col-lg-6 mb-4">
                <div class="goods-detail-card">
                  <c:choose>
                    <c:when test="${not empty goods.imageList}">
                      <img id="mainImage" src="${pageContext.request.contextPath}${goods.imageList[0].imgPath}"
                        class="goods-image-main" alt="${goods.goodsTitle}">
                      <c:if test="${goods.imageList.size() > 1}">
                        <div class="goods-image-thumbs">
                          <c:forEach items="${goods.imageList}" var="image" varStatus="status">
                            <img src="${pageContext.request.contextPath}${image.imgPath}"
                              class="goods-image-thumb ${status.first ? 'active' : ''}" onclick="changeMainImage(this)"
                              alt="商品图片">
                          </c:forEach>
                        </div>
                      </c:if>
                    </c:when>
                    <c:otherwise>
                      <img src="${pageContext.request.contextPath}/static/goods/test.jpg" class="goods-image-main"
                        alt="${goods.goodsTitle}">
                    </c:otherwise>
                  </c:choose>
                </div>
              </div>

              <!-- 右侧：商品信息 -->
              <div class="col-lg-6">
                <div class="goods-detail-card">
                  <h2>${goods.goodsTitle}</h2>

                  <div class="price-section">
                    <span class="current-price">¥ ${goods.price}</span>
                    <c:if test="${goods.originalPrice > 0}">
                      <span class="original-price">¥ ${goods.originalPrice}</span>
                    </c:if>
                  </div>

                  <div class="goods-info-item">
                    <span class="goods-info-label">品类：</span>
                    <span>${goods.categoryName}</span>
                  </div>

                  <div class="goods-info-item">
                    <span class="goods-info-label">卖家：</span>
                    <span>${goods.sellerName}</span>
                  </div>

                  <div class="goods-info-item">
                    <span class="goods-info-label">发布时间：</span>
                    <span>
                      <fmt:formatDate value="${goods.createTime}" pattern="yyyy-MM-dd HH:mm" />
                    </span>
                  </div>

                  <div class="goods-info-item">
                    <span class="goods-info-label">商品描述：</span>
                    <p class="mt-2">${goods.description}</p>
                  </div>

                  <!-- 操作按钮 -->
                  <div class="mt-4">
                    <c:choose>
                      <c:when test="${currentUser.id == goods.sellerId}">
                        <!-- 商品所属用户可见的操作按钮 -->
                        <button class="btn btn-warning me-2" onclick="editGoods()">
                          <i class="fas fa-edit"></i> 编辑
                        </button>
                        <c:if test="${goods.status == 1}">
                          <button class="btn btn-secondary me-2" onclick="offShelfGoods()">
                            <i class="fas fa-archive"></i> 下架
                          </button>
                        </c:if>
                        <c:if test="${goods.status == 3}">
                          <button class="btn btn-success me-2" onclick="onShelfGoods()">
                            <i class="fas fa-upload"></i> 上架
                          </button>
                        </c:if>
                        <button class="btn btn-danger" onclick="deleteGoods()">
                          <i class="fas fa-trash"></i> 删除
                        </button>
                      </c:when>
                      <c:otherwise>
                        <!-- 其他用户可见的操作按钮 -->
                        <button class="btn btn-success me-2" onclick="buyNow()">
                          <i class="fas fa-shopping-cart"></i> 立即购买
                        </button>
                        <button class="btn btn-primary me-2" onclick="contactSeller()">
                          <i class="fas fa-comment"></i> 联系卖家
                        </button>
                        <button class="btn btn-outline-danger btn-collection ${goods.isCollected ? 'collected' : ''}"
                          onclick="toggleCollection()">
                          <i class="fas fa-heart"></i> ${goods.isCollected ? '已收藏' : '收藏'}
                        </button>
                      </c:otherwise>
                    </c:choose>
                  </div>
                </div>

                <!-- 留言板 -->
                <div class="goods-detail-card comment-section">
                  <h4><i class="fas fa-message"></i> 留言板</h4>
                  <p class="text-muted small">有关商品的问题，欢迎在此留言沟通</p>
                  <hr>

                  <!-- 发表留言 -->
                  <div class="mb-4">
                    <textarea class="form-control" id="commentContent" rows="3" placeholder="写下您的留言..."></textarea>
                    <button class="btn btn-primary mt-2" onclick="submitComment()">
                      <i class="fas fa-paper-plane"></i> 发表留言
                    </button>
                  </div>

                  <!-- 留言列表 -->
                  <div id="commentList">
                    <c:choose>
                      <c:when test="${not empty commentList}">
                        <c:forEach items="${commentList}" var="comment">
                          <div class="comment-item">
                            <div class="comment-header">
                              <img src="${pageContext.request.contextPath}${comment.avatarPath}" class="comment-avatar"
                                alt="${comment.username}">
                              <span class="comment-user">${comment.username}</span>
                              <span class="comment-time">
                                <fmt:formatDate value="${comment.createTime}" pattern="yyyy-MM-dd HH:mm" />
                              </span>
                            </div>
                            <div class="comment-content">
                              ${comment.content}
                              <div class="mt-2">
                                <a href="javascript:void(0)" class="text-muted small"
                                  onclick="showReplyBox(${comment.id})">
                                  <i class="fas fa-reply"></i> 回复
                                </a>
                              </div>
                              <!-- 回复输入框 -->
                              <div class="reply-box" id="replyBox-${comment.id}" style="display: none;">
                                <textarea class="form-control mt-2" id="replyContent-${comment.id}" rows="2"
                                  placeholder="写下您的回复..."></textarea>
                                <button class="btn btn-sm btn-primary mt-2" onclick="submitReply(${comment.id})">
                                  <i class="fas fa-paper-plane"></i> 回复
                                </button>
                              </div>
                              <!-- 回复列表 -->
                              <c:if test="${not empty comment.replyList}">
                                <div class="reply-list">
                                  <c:forEach items="${comment.replyList}" var="reply">
                                    <div class="reply-item">
                                      <div class="comment-header">
                                        <img src="${pageContext.request.contextPath}${reply.avatarPath}"
                                          class="comment-avatar" alt="${reply.username}"
                                          style="width: 30px; height: 30px;">
                                        <span class="comment-user">${reply.username}</span>
                                        <span class="comment-time">
                                          <fmt:formatDate value="${reply.createTime}" pattern="yyyy-MM-dd HH:mm" />
                                        </span>
                                      </div>
                                      <div class="comment-content">
                                        ${reply.content}
                                      </div>
                                    </div>
                                  </c:forEach>
                                </div>
                              </c:if>
                            </div>
                          </div>
                        </c:forEach>
                      </c:when>
                      <c:otherwise>
                        <p class="text-muted text-center">暂无留言，欢迎留言咨询商品详情~</p>
                      </c:otherwise>
                    </c:choose>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </section>

        <!-- 页脚 -->
        <footer>
          <div class="container">
            <p class="mb-0">© 2024 校园二手市场交易与物流配送系统 - 基于SSM框架开发</p>
          </div>
        </footer>

        <!-- jQuery -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <!-- 聊天窗口组件 -->
        <script src="${pageContext.request.contextPath}/static/js/chat-window.js"></script>

        <script>
          var goodsId = ${ goods.id };

          // 切换主图
          function changeMainImage(img) {
            $('#mainImage').attr('src', $(img).attr('src'));
            $('.goods-image-thumb').removeClass('active');
            $(img).addClass('active');
          }

          // 收藏/取消收藏
          function toggleCollection() {
            $.ajax({
              url: '${pageContext.request.contextPath}/goods/toggleCollection/' + goodsId,
              type: 'POST',
              success: function (result) {
                if (result.code === 200) {
                  var btn = $('.btn-collection');
                  if (btn.hasClass('collected')) {
                    btn.removeClass('collected');
                    btn.html('<i class="fas fa-heart"></i> 收藏');
                  } else {
                    btn.addClass('collected');
                    btn.html('<i class="fas fa-heart"></i> 已收藏');
                  }
                } else if (result.code === 401) {
                  alert('请先登录');
                  window.location.href = '${pageContext.request.contextPath}/welcome';
                } else {
                  alert(result.message);
                }
              }
            });
          }

          // 发表评论
          function submitComment() {
            var content = $('#commentContent').val().trim();
            if (!content) {
              alert('请输入评论内容');
              return;
            }

            $.ajax({
              url: '${pageContext.request.contextPath}/goods/addComment',
              type: 'POST',
              data: {
                goodsId: goodsId,
                content: content,
                parentId: 0
              },
              success: function (result) {
                if (result.code === 200) {
                  alert('留言成功');
                  location.reload();
                } else if (result.code === 401) {
                  alert('请先登录');
                } else {
                  alert(result.message);
                }
              }
            });
          }

          // 显示回复框
          function showReplyBox(commentId) {
            $('#replyBox-' + commentId).toggle();
          }

          // 提交回复
          function submitReply(parentId) {
            var content = $('#replyContent-' + parentId).val().trim();
            if (!content) {
              alert('请输入回复内容');
              return;
            }

            $.ajax({
              url: '${pageContext.request.contextPath}/goods/addComment',
              type: 'POST',
              data: {
                goodsId: goodsId,
                content: content,
                parentId: parentId
              },
              success: function (result) {
                if (result.code === 200) {
                  alert('回复成功');
                  location.reload();
                } else if (result.code === 401) {
                  alert('请先登录');
                } else {
                  alert(result.message);
                }
              }
            });
          }

          // 下架商品
          function offShelfGoods() {
            if (confirm('确定要下架该商品吗？')) {
              $.ajax({
                url: '${pageContext.request.contextPath}/goods/offShelf/' + goodsId,
                type: 'POST',
                success: function (result) {
                  if (result.code === 200) {
                    alert('下架成功');
                    location.reload();
                  } else {
                    alert(result.message);
                  }
                }
              });
            }
          }

          // 上架商品
          function onShelfGoods() {
            if (confirm('确定要上架该商品吗？')) {
              $.ajax({
                url: '${pageContext.request.contextPath}/goods/onShelf/' + goodsId,
                type: 'POST',
                success: function (result) {
                  if (result.code === 200) {
                    alert('上架成功');
                    location.reload();
                  } else {
                    alert(result.message);
                  }
                }
              });
            }
          }

          // 删除商品
          function deleteGoods() {
            if (confirm('确定要删除该商品吗？删除后无法恢复！')) {
              $.ajax({
                url: '${pageContext.request.contextPath}/goods/delete/' + goodsId,
                type: 'POST',
                success: function (result) {
                  if (result.code === 200) {
                    alert('删除成功');
                    window.location.href = '${pageContext.request.contextPath}/myItems';
                  } else {
                    alert(result.message);
                  }
                }
              });
            }
          }

          // 编辑商品
          function editGoods() {
            window.location.href = '${pageContext.request.contextPath}/goods/edit/' + goodsId;
          }

          // 立即购买
          function buyNow() {
            var goodsId = ${ goods.id };

            $.ajax({
              url: '${pageContext.request.contextPath}/order/create',
              type: 'POST',
              data: {
                goodsId: goodsId
              },
              success: function (result) {
                if (result.code === 200) {
                  // 创建订单成功，跳转到支付页面
                  window.location.href = '${pageContext.request.contextPath}/order/pay/' + result.data.id;
                } else {
                  alert(result.message || '创建订单失败');
                }
              },
              error: function () {
                alert('请求失败，请重试');
              }
            });
          }

          // 初始化聊天窗口组件
          ChatWindow.init('${pageContext.request.contextPath}');

          // 加载未读消息数
          function loadUnreadCount() {
            $.get('${pageContext.request.contextPath}/chat/unreadCount', function (result) {
              if (result.success && result.data > 0) {
                $('#navUnreadBadge').show();
              } else {
                $('#navUnreadBadge').hide();
              }
            });
          }

          // 页面加载时获取未读消息
          loadUnreadCount();
          // 定期检查未读消息（每30秒）
          setInterval(loadUnreadCount, 30000);

          // 联系卖家
          function contactSeller() {
            var sellerId = ${ goods.sellerId };
            var sellerName = '${goods.sellerName}';
            ChatWindow.open(sellerId, sellerName);
          }
        </script>
      </body>

      </html>