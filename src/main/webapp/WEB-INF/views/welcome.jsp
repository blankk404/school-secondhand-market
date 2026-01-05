<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>欢迎 - 杭师大二手市场</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
      body {
        overflow-x: hidden;
      }

      .navbar {
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      }

      .navbar-brand {
        font-weight: bold;
        color: #667eea !important;
      }

      .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 100px 0;
        text-align: center;
        min-height: 60vh;
        display: flex;
        align-items: center;
      }

      .content-section {
        padding: 60px 0;
      }

      .feature-card {
        text-align: center;
        padding: 30px;
        border-radius: 10px;
        transition: transform 0.3s;
      }

      .feature-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      }

      .feature-icon {
        font-size: 3rem;
        color: #667eea;
        margin-bottom: 20px;
      }

      footer {
        background: #f8f9fa;
        padding: 30px 0;
        text-align: center;
        color: #6c757d;
      }

      /* 浮窗样式 */
      .modal-content {
        border-radius: 15px;
      }

      .modal-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border-radius: 15px 15px 0 0;
      }

      .modal-header .btn-close {
        filter: brightness(0) invert(1);
      }

      .form-control:focus {
        border-color: #667eea;
        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
      }

      .btn-primary-custom {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        width: 100%;
        padding: 12px;
        font-size: 16px;
        font-weight: bold;
      }

      .btn-primary-custom:hover {
        opacity: 0.9;
        transform: translateY(-2px);
        transition: all 0.3s;
      }

      .btn-hero {
        padding: 15px 40px;
        font-size: 1.2rem;
        border-radius: 50px;
        font-weight: bold;
      }
    </style>
  </head>

  <body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light sticky-top">
      <div class="container">
        <a class="navbar-brand" href="javascript:void(0)">
          <img src="${pageContext.request.contextPath}/static/logo/logo.webp" alt="Logo"
            style="height: 30px; margin-right: 8px;"> 杭师大二手市场
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item">
              <a class="nav-link" href="#" data-bs-toggle="modal" data-bs-target="#loginModal">
                <i class="fas fa-sign-in-alt"></i> 登录
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-bs-toggle="modal" data-bs-target="#registerModal">
                <i class="fas fa-user-plus"></i> 注册
              </a>
            </li>
          </ul>
        </div>
      </div>
    </nav>

    <!-- Hero区域 -->
    <section class="hero-section">
      <div class="container">
        <h1 class="display-4 mb-4">欢迎来到杭师大二手市场</h1>
        <p class="lead mb-4">让闲置物品流动起来，让校园生活更美好</p>
        <button class="btn btn-light btn-lg btn-hero" data-bs-toggle="modal" data-bs-target="#loginModal">
          <i class="fas fa-sign-in-alt"></i> 立即登录
        </button>
      </div>
    </section>

    <!-- 功能特色区域 -->
    <section class="content-section">
      <div class="container">
        <h2 class="text-center mb-5">平台特色</h2>
        <div class="row">
          <div class="col-md-4 mb-4">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="fas fa-shield-alt"></i>
              </div>
              <h4>安全可靠</h4>
              <p class="text-muted">校内实名认证，交易更放心</p>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="fas fa-shipping-fast"></i>
              </div>
              <h4>快速配送</h4>
              <p class="text-muted">校园物流，当日达</p>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="fas fa-comments"></i>
              </div>
              <h4>便捷沟通</h4>
              <p class="text-muted">在线交流，轻松交易</p>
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

    <!-- 登录浮窗 -->
    <div class="modal fade" id="loginModal" tabindex="-1">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">
              <i class="fas fa-sign-in-alt"></i> 用户登录
            </h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body p-4">
            <form id="loginForm">
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-id-card"></i> 学号
                </label>
                <input type="text" class="form-control" id="loginStudentId" placeholder="请输入学号" maxlength="20" required>
              </div>
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-lock"></i> 密码
                </label>
                <input type="password" class="form-control" id="loginPassword" placeholder="请输入密码" required>
              </div>
              <div class="mb-3">
                <div id="loginErrorMsg" class="text-danger small"></div>
              </div>
              <button type="submit" class="btn btn-primary btn-primary-custom">
                <i class="fas fa-sign-in-alt"></i> 登录
              </button>
              <div class="text-center mt-3">
                <span class="text-muted">还没有账号？</span>
                <a href="#" class="text-decoration-none" data-bs-dismiss="modal" data-bs-toggle="modal"
                  data-bs-target="#registerModal">
                  立即注册
                </a>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>

    <!-- 注册浮窗 -->
    <div class="modal fade" id="registerModal" tabindex="-1">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">
              <i class="fas fa-user-plus"></i> 用户注册
            </h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body p-4">
            <form id="registerForm">
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-id-card"></i> 学号 <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="registerStudentId" placeholder="请输入学号" maxlength="20"
                  required>
                <div class="invalid-feedback" id="studentIdError"></div>
              </div>
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-user"></i> 用户名 <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="registerUsername" placeholder="请输入用户名" required>
                <div class="invalid-feedback" id="usernameError"></div>
              </div>
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-lock"></i> 密码 <span class="text-danger">*</span>
                </label>
                <input type="password" class="form-control" id="registerPassword" placeholder="请输入密码（至少6位）" required>
                <div class="invalid-feedback" id="passwordError"></div>
              </div>
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-lock"></i> 确认密码 <span class="text-danger">*</span>
                </label>
                <input type="password" class="form-control" id="confirmPassword" placeholder="请再次输入密码" required>
                <div class="invalid-feedback" id="confirmPasswordError"></div>
              </div>
              <div class="mb-3">
                <label class="form-label">
                  <i class="fas fa-phone"></i> 手机号 <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="registerPhone" placeholder="请输入11位手机号" maxlength="11"
                  required>
                <div class="invalid-feedback" id="phoneError"></div>
              </div>
              <div class="mb-3">
                <div id="registerErrorMsg" class="text-danger small"></div>
                <div id="registerSuccessMsg" class="text-success small"></div>
              </div>
              <button type="submit" class="btn btn-primary btn-primary-custom">
                <i class="fas fa-check"></i> 立即注册
              </button>
              <div class="text-center mt-3">
                <span class="text-muted">已有账号？</span>
                <a href="#" class="text-decoration-none" data-bs-dismiss="modal" data-bs-toggle="modal"
                  data-bs-target="#loginModal">
                  立即登录
                </a>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
      $(document).ready(function () {
        // ===== 登录表单处理 =====
        $('#loginForm').submit(function (e) {
          e.preventDefault();

          var studentId = $('#loginStudentId').val().trim();
          var password = $('#loginPassword').val();

          // 前端验证
          if (!studentId) {
            $('#loginErrorMsg').text('请输入学号');
            return;
          }
          if (!password) {
            $('#loginErrorMsg').text('请输入密码');
            return;
          }

          // 发送登录请求
          $.ajax({
            url: '${pageContext.request.contextPath}/user/doLogin',
            type: 'POST',
            data: {
              studentId: studentId,
              password: password
            },
            success: function (result) {
              if (result.code === 200) {
                // 登录成功，跳转到首页
                window.location.href = '${pageContext.request.contextPath}/home';
              } else {
                // 登录失败，显示错误信息
                $('#loginErrorMsg').text(result.message);
              }
            },
            error: function () {
              $('#loginErrorMsg').text('登录失败，请稍后重试');
            }
          });
        });

        // 清除登录错误信息
        $('#loginStudentId, #loginPassword').focus(function () {
          $('#loginErrorMsg').text('');
        });

        // ===== 注册表单处理 =====
        $('#registerForm').submit(function (e) {
          e.preventDefault();

          var studentId = $('#registerStudentId').val().trim();
          var username = $('#registerUsername').val().trim();
          var password = $('#registerPassword').val();
          var confirmPassword = $('#confirmPassword').val();
          var phone = $('#registerPhone').val().trim();

          // 前端验证
          var isValid = true;

          // 清空所有错误信息
          $('.invalid-feedback').text('');

          if (!studentId) {
            $('#studentIdError').text('请输入学号');
            isValid = false;
          }

          if (!username) {
            $('#usernameError').text('请输入用户名');
            isValid = false;
          }

          if (!password) {
            $('#passwordError').text('请输入密码');
            isValid = false;
          } else if (password.length < 6) {
            $('#passwordError').text('密码至少6位');
            isValid = false;
          }

          if (!confirmPassword) {
            $('#confirmPasswordError').text('请确认密码');
            isValid = false;
          } else if (password !== confirmPassword) {
            $('#confirmPasswordError').text('两次密码不一致');
            isValid = false;
          }

          if (!phone) {
            $('#phoneError').text('请输入手机号');
            isValid = false;
          } else if (!/^1[3-9]\d{9}$/.test(phone)) {
            $('#phoneError').text('手机号格式不正确');
            isValid = false;
          }

          if (!isValid) {
            return;
          }

          // 发送注册请求
          $.ajax({
            url: '${pageContext.request.contextPath}/user/doRegister',
            type: 'POST',
            data: {
              studentId: studentId,
              username: username,
              password: password,
              phone: phone
            },
            success: function (result) {
              if (result.code === 200) {
                // 注册成功
                $('#registerSuccessMsg').text(result.message);
                $('#registerErrorMsg').text('');
                // 1.5秒后关闭注册浮窗，打开登录浮窗
                setTimeout(function () {
                  $('#registerModal').modal('hide');
                  $('#loginModal').modal('show');
                  // 清空表单
                  $('#registerForm')[0].reset();
                  $('#registerSuccessMsg').text('');
                }, 1500);
              } else {
                // 注册失败
                $('#registerErrorMsg').text(result.message);
                $('#registerSuccessMsg').text('');
              }
            },
            error: function () {
              $('#registerErrorMsg').text('注册失败，请稍后重试');
              $('#registerSuccessMsg').text('');
            }
          });
        });

        // 清除注册错误信息
        $('#registerForm input').focus(function () {
          $('.invalid-feedback').text('');
          $('#registerErrorMsg').text('');
          $('#registerSuccessMsg').text('');
        });
      });
    </script>
  </body>

  </html>