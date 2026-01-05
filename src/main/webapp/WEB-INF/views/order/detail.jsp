<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html lang="zh-CN">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>订单详情 - 校园二手交易平台</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
          body {
            background: #f5f5f5;
            padding-top: 20px;
            padding-bottom: 40px;
          }

          .order-container {
            max-width: 1000px;
            margin: 0 auto;
          }

          .order-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-bottom: 20px;
          }

          .order-status {
            text-align: center;
            padding: 40px 0;
            border-bottom: 2px solid #f0f0f0;
            margin-bottom: 30px;
          }

          .status-icon {
            font-size: 4rem;
            margin-bottom: 20px;
          }

          .status-text {
            font-size: 1.5rem;
            font-weight: bold;
            margin-bottom: 10px;
          }

          .order-info-row {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid #f0f0f0;
          }

          .order-info-row:last-child {
            border-bottom: none;
          }

          .order-info-label {
            color: #666;
            font-weight: 500;
          }

          .order-info-value {
            font-weight: bold;
          }

          .goods-item {
            display: flex;
            align-items: center;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
            margin: 20px 0;
          }

          .goods-image {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            margin-right: 20px;
          }

          .goods-info {
            flex: 1;
          }

          .goods-title {
            font-weight: bold;
            font-size: 1.2rem;
            margin-bottom: 10px;
          }

          .goods-price {
            color: #ff4757;
            font-size: 1.5rem;
            font-weight: bold;
          }

          .address-info {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
          }

          .total-price {
            font-size: 2rem;
            color: #ff4757;
            font-weight: bold;
          }
        </style>
      </head>

      <body>
        <div class="order-container">
          <!-- 返回按钮 -->
          <div class="mb-3">
            <button class="btn btn-outline-secondary" onclick="window.history.back()">
              <i class="fas fa-arrow-left"></i> 返回
            </button>
          </div>

          <!-- 订单状态 -->
          <div class="order-card">
            <div class="order-status">
              <c:choose>
                <c:when test="${order.status == 0}">
                  <div class="status-icon text-warning"><i class="fas fa-clock"></i></div>
                  <div class="status-text text-warning">等待买家付款</div>
                </c:when>
                <c:when test="${order.status == 1}">
                  <div class="status-icon text-info"><i class="fas fa-box"></i></div>
                  <div class="status-text text-info">等待卖家发货</div>
                </c:when>
                <c:when test="${order.status == 2}">
                  <div class="status-icon text-primary"><i class="fas fa-shipping-fast"></i></div>
                  <div class="status-text text-primary">商品运输中</div>
                </c:when>
                <c:when test="${order.status == 3}">
                  <div class="status-icon text-success"><i class="fas fa-check-circle"></i></div>
                  <div class="status-text text-success">交易完成</div>
                </c:when>
                <c:when test="${order.status == 4}">
                  <div class="status-icon text-danger"><i class="fas fa-times-circle"></i></div>
                  <div class="status-text text-danger">订单已取消</div>
                </c:when>
              </c:choose>
              <p class="text-muted">订单编号：${order.orderNo}</p>
            </div>

            <!-- 订单基本信息 -->
            <div class="order-info-row">
              <span class="order-info-label">下单时间</span>
              <span class="order-info-value">
                <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss" />
              </span>
            </div>
            <c:if test="${order.status != 0}">
              <div class="order-info-row">
                <span class="order-info-label">更新时间</span>
                <span class="order-info-value">
                  <fmt:formatDate value="${order.updateTime}" pattern="yyyy-MM-dd HH:mm:ss" />
                </span>
              </div>
            </c:if>
          </div>

          <!-- 商品信息 -->
          <div class="order-card">
            <h5 class="mb-3"><i class="fas fa-box-open"></i> 商品信息</h5>
            <div class="goods-item">
              <c:choose>
                <c:when test="${not empty goods.imageList}">
                  <img src="${pageContext.request.contextPath}${goods.imageList[0].imgPath}" class="goods-image"
                    alt="${goods.goodsTitle}">
                </c:when>
                <c:otherwise>
                  <img src="${pageContext.request.contextPath}/static/goods/test.jpg" class="goods-image"
                    alt="${goods.goodsTitle}">
                </c:otherwise>
              </c:choose>
              <div class="goods-info">
                <div class="goods-title">${goods.goodsTitle}</div>
                <p class="text-muted mb-2">${goods.categoryName}</p>
                <div class="goods-price">¥
                  <fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
                </div>
              </div>
            </div>
          </div>

          <!-- 收货信息 -->
          <div class="order-card">
            <h5 class="mb-3"><i class="fas fa-map-marker-alt"></i> 收货信息</h5>
            <div class="address-info">
              <div class="mb-2"><strong>收货人：</strong>${order.buyerName}</div>
              <div class="mb-2"><strong>联系电话：</strong>${order.receivePhone != null && order.receivePhone != '' ?
                order.receivePhone : order.buyerPhone}</div>
              <div><strong>收货地址：</strong>${order.receiveAddress != null && order.receiveAddress != '' ?
                order.receiveAddress : order.buyerAddress}</div>
            </div>
          </div>

          <!-- 订单金额 -->
          <div class="order-card">
            <h5 class="mb-3"><i class="fas fa-calculator"></i> 订单金额</h5>
            <div class="d-flex justify-content-between align-items-center">
              <span class="order-info-label">商品金额：</span>
              <span class="order-info-value">¥
                <fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
              </span>
            </div>
            <hr>
            <div class="d-flex justify-content-between align-items-center">
              <span class="order-info-label">实付款：</span>
              <span class="total-price">¥
                <fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
              </span>
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="order-card">
            <div class="d-flex justify-content-end gap-3">
              <c:choose>
                <%-- 买家视角 --%>
                  <c:when test="${currentUser.id == order.buyerId}">
                    <c:choose>
                      <c:when test="${order.status == 0}">
                        <button class="btn btn-primary" onclick="goToPay()">
                          <i class="fas fa-credit-card"></i> 去支付
                        </button>
                        <button class="btn btn-danger" onclick="cancelOrder()">
                          <i class="fas fa-times"></i> 取消订单
                        </button>
                      </c:when>
                      <c:when test="${order.status == 2}">
                        <button class="btn btn-success" onclick="confirmReceive()">
                          <i class="fas fa-check"></i> 确认收货
                        </button>
                      </c:when>
                      <c:when test="${order.status == 3}">
                        <button class="btn btn-primary" onclick="goToEvaluate()">
                          <i class="fas fa-star"></i> 去评价
                        </button>
                      </c:when>
                    </c:choose>
                  </c:when>
                  <%-- 卖家视角 --%>
                    <c:when test="${currentUser.id == order.sellerId}">
                      <c:if test="${order.status == 1}">
                        <button class="btn btn-primary" onclick="goToShip()">
                          <i class="fas fa-shipping-fast"></i> 去发货
                        </button>
                      </c:if>
                    </c:when>
              </c:choose>
            </div>
          </div>
        </div>

        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
          var orderId = ${ order.id };

          function goToPay() {
            window.location.href = '${pageContext.request.contextPath}/order/pay/' + orderId;
          }

          function cancelOrder() {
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
                  location.reload();
                } else {
                  alert(result.message || '取消失败');
                }
              },
              error: function () {
                alert('请求失败');
              }
            });
          }

          function confirmReceive() {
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
                  location.reload();
                } else {
                  alert(result.message || '操作失败');
                }
              },
              error: function () {
                alert('请求失败');
              }
            });
          }

          function confirmShip() {
            window.location.href = '${pageContext.request.contextPath}/logistics?orderId=' + orderId;
          }

          function goToShip() {
            window.location.href = '${pageContext.request.contextPath}/logistics?orderId=' + orderId;
          }

          function goToEvaluate() {
            var orderId = ${ order.id };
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
                    // 跳转到订单管理页面并打开评价弹窗
                    window.location.href = '${pageContext.request.contextPath}/orderManage?evaluate=' + orderId;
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
        </script>
      </body>

      </html>