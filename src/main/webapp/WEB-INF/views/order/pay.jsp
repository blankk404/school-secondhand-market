<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html lang="zh-CN">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>订单支付 - 校园二手交易平台</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
          body {
            background: #f5f5f5;
          }

          .pay-container {
            max-width: 800px;
            margin: 50px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
          }

          .order-info {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 30px;
          }

          .goods-item {
            display: flex;
            align-items: center;
            padding: 15px;
            background: white;
            border-radius: 8px;
            margin-bottom: 20px;
          }

          .goods-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
            margin-right: 20px;
          }

          .goods-info {
            flex: 1;
          }

          .goods-title {
            font-weight: bold;
            font-size: 1.1rem;
            margin-bottom: 10px;
          }

          .goods-price {
            color: #ff4757;
            font-size: 1.5rem;
            font-weight: bold;
          }

          .payment-method {
            margin-bottom: 30px;
          }

          .payment-option {
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s;
          }

          .payment-option:hover {
            border-color: #667eea;
          }

          .payment-option.active {
            border-color: #667eea;
            background: #f0f4ff;
          }

          .payment-option input[type="radio"] {
            margin-right: 10px;
          }

          .payment-icon {
            font-size: 2rem;
            margin-right: 15px;
          }

          .total-amount {
            font-size: 2rem;
            color: #ff4757;
            font-weight: bold;
            text-align: right;
          }
        </style>
      </head>

      <body>
        <div class="pay-container">
          <h2 class="mb-4"><i class="fas fa-credit-card"></i> 订单支付</h2>

          <!-- 订单信息 -->
          <div class="order-info">
            <h5 class="mb-3">订单信息</h5>
            <div class="row mb-3">
              <div class="col-md-6">
                <p><strong>订单编号：</strong>${order.orderNo}</p>
                <p><strong>下单时间：</strong>
                  <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss" />
                </p>
              </div>
            </div>
            <div class="row">
              <div class="col-md-6 mb-3">
                <label class="form-label"><strong>收货地址：</strong></label>
                <textarea class="form-control" id="receiveAddress" rows="2"
                  placeholder="请输入收货地址"><c:choose><c:when test="${not empty order.receiveAddress}">${order.receiveAddress}</c:when><c:otherwise>${user.address}</c:otherwise></c:choose></textarea>
              </div>
              <div class="col-md-6 mb-3">
                <label class="form-label"><strong>联系电话：</strong></label>
                <input type="text" class="form-control" id="receivePhone" maxlength="11" placeholder="请输入联系电话"
                  value="<c:choose><c:when test='${not empty order.receivePhone}'>${order.receivePhone}</c:when><c:otherwise>${user.phone}</c:otherwise></c:choose>">
              </div>
            </div>
          </div>

          <!-- 商品信息 -->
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
              <div class="goods-price">¥
                <fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
              </div>
            </div>
          </div>

          <!-- 支付方式 -->
          <div class="payment-method">
            <h5 class="mb-3">选择支付方式</h5>
            <div class="payment-option active" onclick="selectPayment('alipay', this)">
              <input type="radio" name="payment" value="alipay" checked>
              <i class="fab fa-alipay payment-icon" style="color: #1677FF;"></i>
              <strong>支付宝</strong>
            </div>
            <div class="payment-option" onclick="selectPayment('wechat', this)">
              <input type="radio" name="payment" value="wechat">
              <i class="fab fa-weixin payment-icon" style="color: #07C160;"></i>
              <strong>微信支付</strong>
            </div>
            <div class="payment-option" onclick="selectPayment('bank', this)">
              <input type="radio" name="payment" value="bank">
              <i class="fas fa-credit-card payment-icon" style="color: #FF6B00;"></i>
              <strong>银行卡</strong>
            </div>
          </div>

          <!-- 支付金额 -->
          <div class="d-flex justify-content-between align-items-center mb-4">
            <h5>应付金额：</h5>
            <div class="total-amount">¥
              <fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="d-flex justify-content-end gap-3">
            <button class="btn btn-secondary" onclick="window.history.back()">
              <i class="fas fa-arrow-left"></i> 返回
            </button>
            <button class="btn btn-primary btn-lg" onclick="submitPayment()">
              <i class="fas fa-check"></i> 确认支付
            </button>
          </div>
        </div>

        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
          var selectedPaymentMethod = 'alipay';
          var orderId = ${ order.id };
          var receiveInfoSaveTimer = null;
          var lastSavedReceiveAddress = null;
          var lastSavedReceivePhone = null;

          function selectPayment(method, element) {
            selectedPaymentMethod = method;

            // 更新选中状态
            $('.payment-option').removeClass('active');
            $(element).addClass('active');

            // 更新radio状态
            $('input[name="payment"]').prop('checked', false);
            $(element).find('input[name="payment"]').prop('checked', true);
          }

          function submitPayment() {
            var receiveAddress = $('#receiveAddress').val().trim();
            var receivePhone = $('#receivePhone').val().trim();

            // 验证
            if (!receiveAddress) {
              alert('请输入收货地址');
              return;
            }
            if (!receivePhone) {
              alert('请输入联系电话');
              return;
            }
            if (!/^1[3-9]\d{9}$/.test(receivePhone)) {
              alert('请输入正确的手机号');
              return;
            }

            $.ajax({
              url: '${pageContext.request.contextPath}/order/pay',
              type: 'POST',
              data: {
                orderId: orderId,
                paymentMethod: selectedPaymentMethod,
                receiveAddress: receiveAddress,
                receivePhone: receivePhone
              },
              success: function (result) {
                if (result.code === 200) {
                  alert('支付成功！');
                  window.location.href = '${pageContext.request.contextPath}/profile';
                } else {
                  alert(result.message || '支付失败');
                }
              },
              error: function () {
                alert('支付请求失败，请重试');
              }
            });
          }

          function saveReceiveInfo(immediate) {
            var receiveAddress = $('#receiveAddress').val().trim();
            var receivePhone = $('#receivePhone').val().trim();

            // 只要有一个字段有值且发生了变化就保存
            if (!receiveAddress && !receivePhone) {
              return;
            }

            if (receiveAddress === lastSavedReceiveAddress && receivePhone === lastSavedReceivePhone) {
              return;
            }

            var doSave = function () {
              $.ajax({
                url: '${pageContext.request.contextPath}/order/updateReceiveInfo',
                type: 'POST',
                data: {
                  orderId: orderId,
                  receiveAddress: receiveAddress,
                  receivePhone: receivePhone
                },
                success: function (result) {
                  if (result.code === 200) {
                    lastSavedReceiveAddress = receiveAddress;
                    lastSavedReceivePhone = receivePhone;
                    console.log('收货信息已自动保存');
                  }
                },
                error: function () {
                  console.log('收货信息保存失败');
                }
              });
            };

            if (immediate) {
              doSave();
              return;
            }

            if (receiveInfoSaveTimer) {
              clearTimeout(receiveInfoSaveTimer);
            }
            receiveInfoSaveTimer = setTimeout(doSave, 600);
          }

          $(document).ready(function () {
            lastSavedReceiveAddress = $('#receiveAddress').val().trim();
            lastSavedReceivePhone = $('#receivePhone').val().trim();

            $('#receiveAddress').on('input', function () {
              saveReceiveInfo(false);
            });
            $('#receivePhone').on('input', function () {
              saveReceiveInfo(false);
            });

            window.addEventListener('beforeunload', function () {
              saveReceiveInfo(true);
            });
          });
        </script>
      </body>

      </html>