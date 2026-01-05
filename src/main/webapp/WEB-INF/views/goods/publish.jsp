<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <!DOCTYPE html>
    <html lang="zh-CN">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>发布商品 - 校园二手市场</title>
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

        .publish-form {
          background: white;
          border-radius: 10px;
          box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
          padding: 40px;
          max-width: 800px;
          margin: 0 auto;
        }

        .image-upload-area {
          border: 2px dashed #ddd;
          border-radius: 10px;
          padding: 30px;
          text-align: center;
          cursor: pointer;
          transition: all 0.3s;
        }

        .image-upload-area:hover {
          border-color: #667eea;
          background: #f8f9ff;
        }

        .image-preview {
          display: flex;
          flex-wrap: wrap;
          gap: 10px;
          margin-top: 20px;
        }

        .image-preview-item {
          position: relative;
          width: 100px;
          height: 100px;
          border-radius: 5px;
          overflow: hidden;
        }

        .image-preview-item img {
          width: 100%;
          height: 100%;
          object-fit: cover;
        }

        .image-preview-item .remove-btn {
          position: absolute;
          top: 5px;
          right: 5px;
          background: rgba(255, 0, 0, 0.8);
          color: white;
          border: none;
          border-radius: 50%;
          width: 25px;
          height: 25px;
          cursor: pointer;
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
                <a class="nav-link" href="${pageContext.request.contextPath}/logistics">
                  <i class="fas fa-truck"></i> 物流管理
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
          <h2><i class="fas fa-plus-circle"></i> 发布商品</h2>
          <p class="mb-0">发布您的闲置物品</p>
        </div>
      </div>

      <!-- 内容区域 -->
      <section class="content-section">
        <div class="container">
          <div class="publish-form">
            <form id="publishForm" enctype="multipart/form-data">
              <div class="mb-4">
                <label class="form-label"><i class="fas fa-heading"></i> 商品标题 <span class="text-danger">*</span></label>
                <input type="text" class="form-control" id="goodsTitle" name="goodsTitle" placeholder="请输入商品标题"
                  maxlength="100" required>
              </div>

              <div class="row mb-4">
                <div class="col-md-6">
                  <label class="form-label"><i class="fas fa-tag"></i> 二手价格（¥） <span
                      class="text-danger">*</span></label>
                  <input type="number" class="form-control" id="price" name="price" placeholder="请输入二手价格" step="0.01"
                    min="0" required>
                </div>
                <div class="col-md-6">
                  <label class="form-label"><i class="fas fa-money-bill"></i> 原价（¥）</label>
                  <input type="number" class="form-control" id="originalPrice" name="originalPrice"
                    placeholder="请输入原价（选填）" step="0.01" min="0">
                </div>
              </div>

              <div class="mb-4">
                <label class="form-label"><i class="fas fa-list"></i> 商品品类 <span class="text-danger">*</span></label>
                <select class="form-select" id="categoryId" name="categoryId" required>
                  <option value="">请选择品类</option>
                  <c:forEach items="${categories}" var="category">
                    <option value="${category.id}">${category.categoryName}</option>
                  </c:forEach>
                </select>
              </div>

              <div class="mb-4">
                <label class="form-label"><i class="fas fa-align-left"></i> 商品描述</label>
                <textarea class="form-control" id="description" name="description" rows="5"
                  placeholder="请输入商品描述"></textarea>
              </div>

              <div class="mb-4">
                <label class="form-label"><i class="fas fa-images"></i> 商品图片</label>
                <div class="image-upload-area" onclick="document.getElementById('imageUpload').click()">
                  <i class="fas fa-cloud-upload-alt fa-3x text-muted mb-2"></i>
                  <p class="text-muted mb-0">点击上传图片</p>
                  <small class="text-muted">支持jpg、png、gif格式，最多上传5张</small>
                </div>
                <input type="file" id="imageUpload" name="images" accept="image/*" multiple style="display: none;">
                <div class="image-preview" id="imagePreview"></div>
              </div>

              <div class="mb-3">
                <div id="publishMsg"></div>
              </div>

              <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                <button type="button" class="btn btn-secondary" onclick="history.back()">
                  <i class="fas fa-arrow-left"></i> 取消
                </button>
                <button type="submit" class="btn btn-primary">
                  <i class="fas fa-check"></i> 发布商品
                </button>
              </div>
            </form>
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

      <script>
        $(document).ready(function () {
          var selectedFiles = [];

          // 图片上传预览
          $('#imageUpload').change(function () {
            var files = this.files;
            if (files.length + selectedFiles.length > 5) {
              alert('最多只能上传5张图片');
              return;
            }

            for (var i = 0; i < files.length; i++) {
              if (selectedFiles.length >= 5) break;
              selectedFiles.push(files[i]);
            }

            updateImagePreview();
          });

          // 更新图片预览
          function updateImagePreview() {
            var previewDiv = $('#imagePreview');
            previewDiv.empty();

            selectedFiles.forEach(function (file, index) {
              var reader = new FileReader();
              reader.onload = function (e) {
                var itemDiv = $('<div class="image-preview-item"></div>');
                var img = $('<img>').attr('src', e.target.result);
                var removeBtn = $('<button class="remove-btn" type="button"><i class="fas fa-times"></i></button>');

                removeBtn.click(function () {
                  selectedFiles.splice(index, 1);
                  updateImagePreview();
                });

                itemDiv.append(img).append(removeBtn);
                previewDiv.append(itemDiv);
              };
              reader.readAsDataURL(file);
            });
          }

          // 表单提交
          $('#publishForm').submit(function (e) {
            e.preventDefault();

            var goodsTitle = $('#goodsTitle').val().trim();
            var price = $('#price').val();
            var categoryId = $('#categoryId').val();

            // 前端验证
            if (!goodsTitle) {
              showMessage('danger', '请输入商品标题');
              return;
            }
            if (!price || price <= 0) {
              showMessage('danger', '请输入有效的二手价格');
              return;
            }
            if (!categoryId) {
              showMessage('danger', '请选择商品品类');
              return;
            }

            // 使用FormData发送
            var formData = new FormData();
            formData.append('goodsTitle', goodsTitle);
            formData.append('price', price);
            formData.append('originalPrice', $('#originalPrice').val() || 0);
            formData.append('categoryId', categoryId);
            formData.append('description', $('#description').val().trim());

            // 添加图片
            selectedFiles.forEach(function (file) {
              formData.append('images', file);
            });

            // 发送请求
            $.ajax({
              url: '${pageContext.request.contextPath}/goods/doPublish',
              type: 'POST',
              data: formData,
              processData: false,
              contentType: false,
              success: function (result) {
                if (result.code === 200) {
                  showMessage('success', result.message);
                  setTimeout(function () {
                    window.location.href = '${pageContext.request.contextPath}/myItems';
                  }, 1500);
                } else {
                  showMessage('danger', result.message);
                }
              },
              error: function () {
                showMessage('danger', '发布失败，请稍后重试');
              }
            });
          });

          // 显示消息
          function showMessage(type, message) {
            var $msg = $('#publishMsg');
            $msg.removeClass('alert-success alert-danger').addClass('alert alert-' + type).text(message).show();
            setTimeout(function () {
              $msg.fadeOut();
            }, 3000);
          }
        });
      </script>
    </body>

    </html>