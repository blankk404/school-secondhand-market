<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录 - 杭师大二手市场</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
      body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
      }

      .login-container {
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        max-width: 400px;
        width: 100%;
      }

      .login-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 30px;
        text-align: center;
      }

      .login-body {
        padding: 40px;
      }

      .form-control:focus {
        border-color: #667eea;
        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
      }

      .btn-login {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        width: 100%;
        padding: 12px;
        font-size: 16px;
        font-weight: bold;
      }

      .btn-login:hover {
        opacity: 0.9;
        transform: translateY(-2px);
        transition: all 0.3s;
      }
    </style>
  </head>

  <body>
    <div class="login-container">
      <div class="login-header">
        <i class="fas fa-shopping-bag fa-3x mb-3"></i>
        <h2>杭师大二手市场</h2>
        <p class="mb-0">欢迎登录</p>
      </div>
      <div class="login-body">
        <form id="loginForm">
          <div class="mb-3">
            <label class="form-label">
              <i class="fas fa-id-card"></i> 学号
            </label>
            <input type="text" class="form-control" id="studentId" name="studentId" placeholder="请输入学号" maxlength="20"
              required>
          </div>
          <div class="mb-3">
            <label class="form-label">
              <i class="fas fa-lock"></i> 密码
            </label>
            <input type="password" class="form-control" id="password" name="password" placeholder="请输入密码" required>
          </div>
          <div class="mb-3">
            <div id="errorMsg" class="text-danger small"></div>
          </div>
          <button type="submit" class="btn btn-primary btn-login">
            <i class="fas fa-sign-in-alt"></i> 登录
          </button>
          <div class="text-center mt-3">
            <span class="text-muted">还没有账号？</span>
            <a href="${pageContext.request.contextPath}/user/register" class="text-decoration-none">
              立即注册
            </a>
          </div>
        </form>
      </div>
    </div>

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
      $(document).ready(function () {
        // 表单提交处理
        $('#loginForm').submit(function (e) {
          e.preventDefault();

          var studentId = $('#studentId').val().trim();
          var password = $('#password').val();

          // 前端验证
          if (!studentId) {
            $('#errorMsg').text('请输入学号');
            return;
          }
          if (!password) {
            $('#errorMsg').text('请输入密码');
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
                $('#errorMsg').text(result.message);
              }
            },
            error: function () {
              $('#errorMsg').text('登录失败，请稍后重试');
            }
          });
        });

        // 清除错误信息
        $('input').focus(function () {
          $('#errorMsg').text('');
        });
      });
    </script>
  </body>

  </html>