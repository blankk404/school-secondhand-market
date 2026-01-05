<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html lang="zh-CN">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>确认发货 - 校园二手交易平台</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
          body {
            background: #f5f5f5;
          }

          .ship-container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
          }

          .section-title {
            font-size: 1.2rem;
            font-weight: bold;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
          }

          .info-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
          }

          .info-row:last-child {
            border-bottom: none;
          }

          .info-label {
            color: #666;
            font-weight: 500;
          }

          .info-value {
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
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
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
            font-size: 1.3rem;
            font-weight: bold;
          }

          .delivery-method {
            margin-bottom: 20px;
          }

          .delivery-option {
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s;
          }

          .delivery-option:hover {
            border-color: #667eea;
          }

          .delivery-option.active {
            border-color: #667eea;
            background: #f0f4ff;
          }

          .delivery-option input[type="radio"] {
            margin-right: 10px;
          }

          .express-form {
            display: none;
            margin-top: 15px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 5px;
          }

          .express-form.show {
            display: block;
          }
        </style>
      </head>

      <body>
        <div class="ship-container">
          <h2 class="mb-4"><i class="fas fa-shipping-fast"></i> 确认发货信息</h2>

          <!-- 订单基本信息 -->
          <div class="mb-4">
            <div class="section-title">订单信息</div>
            <div class="info-row">
              <span class="info-label">订单编号：</span>
              <span class="info-value">${order.orderNo}</span>
            </div>
            <div class="info-row">
              <span class="info-label">下单时间：</span>
              <span class="info-value">
                <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss" />
              </span>
            </div>
          </div>

          <!-- 商品信息 -->
          <div class="mb-4">
            <div class="section-title">商品信息</div>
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

          <!-- 买卖双方信息 -->
          <div class="mb-4">
            <div class="section-title">买卖双方信息</div>
            <div class="row">
              <div class="col-md-6">
                <h6 class="mb-3"><strong>买家信息</strong></h6>
                <div class="info-row">
                  <span class="info-label">姓名：</span>
                  <span class="info-value">${buyer.username}</span>
                </div>
                <div class="info-row">
                  <span class="info-label">电话：</span>
                  <span class="info-value">${order.receivePhone != null && order.receivePhone != '' ? order.receivePhone
                    : buyer.phone}</span>
                </div>
                <div class="info-row">
                  <span class="info-label">地址：</span>
                  <span class="info-value">${order.receiveAddress != null && order.receiveAddress != '' ?
                    order.receiveAddress : buyer.address}</span>
                </div>
              </div>
              <div class="col-md-6">
                <h6 class="mb-3"><strong>卖家信息（您）</strong></h6>
                <div class="mb-3">
                  <label class="form-label">联系电话：</label>
                  <input type="text" class="form-control" id="sellerPhone" maxlength="11" value="${seller.phone}">
                </div>
                <div class="mb-3">
                  <label class="form-label">发货地址：</label>
                  <textarea class="form-control" id="sellerAddress" rows="2">${seller.address}</textarea>
                </div>
              </div>
            </div>
          </div>

          <!-- 选择发货方式 -->
          <div class="mb-4">
            <div class="section-title">选择发货方式</div>
            <div class="delivery-method">
              <div class="delivery-option active" onclick="selectDeliveryMethod('self', this)">
                <input type="radio" name="deliveryMethod" value="self" checked>
                <strong>自配送</strong>
                <p class="text-muted mb-0 mt-2">由卖家自行配送商品</p>
              </div>
              <div class="delivery-option" onclick="selectDeliveryMethod('express', this)">
                <input type="radio" name="deliveryMethod" value="express">
                <strong>寄快递</strong>
                <p class="text-muted mb-0 mt-2">通过快递公司配送</p>
                <div id="expressForm" class="express-form">
                  <div class="mb-3">
                    <label class="form-label">快递公司：</label>
                    <select class="form-select" id="expressCompany">
                      <option value="">请选择快递公司</option>
                      <option value="中通快递">中通快递</option>
                      <option value="顺丰快递">顺丰快递</option>
                      <option value="圆通快递">圆通快递</option>
                      <option value="申通快递">申通快递</option>
                      <option value="韵达快递">韵达快递</option>
                      <option value="百世快递">百世快递</option>
                      <option value="邮政快递">邮政快递</option>
                      <option value="京东快递">京东快递</option>
                    </select>
                  </div>
                  <div class="mb-3">
                    <label class="form-label">快递单号：</label>
                    <input type="text" class="form-control" id="expressNo" placeholder="请输入快递单号">
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="d-flex justify-content-end gap-3">
            <button class="btn btn-secondary" onclick="window.history.back()">
              <i class="fas fa-arrow-left"></i> 返回
            </button>
            <button class="btn btn-primary btn-lg" onclick="submitShipment()">
              <i class="fas fa-check"></i> 确认发货
            </button>
          </div>
        </div>

        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
          var orderId = ${ order.id };
          var selectedMethod = 'self';

          function selectDeliveryMethod(method, element) {
            selectedMethod = method;

            // 更新选中状态
            $('.delivery-option').removeClass('active');
            $(element).addClass('active');

            // 更新radio状态
            $('input[name="deliveryMethod"]').prop('checked', false);
            $(element).find('input[name="deliveryMethod"]').prop('checked', true);

            // 显示/隐藏快递表单
            if (method === 'express') {
              $('#expressForm').addClass('show');
            } else {
              $('#expressForm').removeClass('show');
            }
          }

          function submitShipment() {
            var sellerPhone = $('#sellerPhone').val().trim();
            var sellerAddress = $('#sellerAddress').val().trim();

            // 验证
            if (!sellerPhone) {
              alert('请输入联系电话');
              return;
            }
            if (!/^1[3-9]\d{9}$/.test(sellerPhone)) {
              alert('请输入正确的手机号');
              return;
            }
            if (!sellerAddress) {
              alert('请输入发货地址');
              return;
            }

            var data = {
              orderId: orderId,
              deliveryMethod: selectedMethod,
              sellerPhone: sellerPhone,
              sellerAddress: sellerAddress
            };

            // 如果选择快递，需要验证快递信息
            if (selectedMethod === 'express') {
              var expressCompany = $('#expressCompany').val();
              var expressNo = $('#expressNo').val().trim();

              if (!expressCompany) {
                alert('请选择快递公司');
                return;
              }
              if (!expressNo) {
                alert('请输入快递单号');
                return;
              }

              data.expressCompany = expressCompany;
              data.expressNo = expressNo;
            }

            $.ajax({
              url: '${pageContext.request.contextPath}/order/ship',
              type: 'POST',
              data: data,
              success: function (result) {
                if (result.code === 200) {
                  alert('发货成功！');
                  window.location.href = '${pageContext.request.contextPath}/logistics';
                } else {
                  alert(result.message || '发货失败');
                }
              },
              error: function () {
                alert('发货请求失败，请重试');
              }
            });
          }
        </script>
      </body>

      </html>