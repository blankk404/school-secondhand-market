<%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <!DOCTYPE html>
  <html lang="zh-CN">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 杭师大二手市场</title>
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
        padding: 20px 0;
      }

      .register-container {
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        max-width: 450px;
        width: 100%;
      }

      .register-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 30px;
        text-align: center;
      }

      .register-body {
        padding: 40px;
      }

      .form-control:focus {
        border-color: #667eea;
        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
      }

      .btn-register {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        width: 100%;
        padding: 12px;
        font-size: 16px;
        font-weight: bold;
      }

      .btn-register:hover {
        opacity: 0.9;
        transform: translateY(-2px);
        transition: all 0.3s;
      }

      .invalid-feedback {
        display: block;
      }
    </style>
  </head>

  <body>
    <div class="register-container">
      <div class="register-header">
        <i class="fas fa-user-plus fa-3x mb-3"></i>
        <h2>用户注册</h2>
        <p class="mb-0">加入杭师大二手市场</p>
      </div>
      <div class="register-body">
        <form id="registerForm">
          <div class="mb-3">
            <label class="form-label">
              <i class="fas fa-id-card"></i> 学号 <span class="text-danger">*</span>
            </label>
            <input type="text" class="form-control" id="studentId" name="studentId" placeholder="请输入学号" maxlength="20"
              required>
            <div class="invalid-feedback" id="studentIdError"></div>
          </div>
          <div class="mb-3">
            <label class="form-label">
              <i class="fas fa-user"></i> 用户名 <span class="text-danger">*</span>
            </label>
            <input type="text" class="form-control" id="username" name="username" placeholder="请输入用户名" required>
            <div class="invalid-feedback" id="usernameError"></div>
          </div>
          <div class="mb-3">
            <label class="form-label">
              <i class="fas fa-lock"></i> 密码 <span class="text-danger">*</span>
            </label>
            <input type="password" class="form-control" id="password" name="password" placeholder="请输入密码（至少6位）"
              required>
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
            <input type="text" class="form-control" id="phone" name="phone" placeholder="请输入11位手机号" maxlength="11"
              required>
            <div class="invalid-feedback" id="phoneError"></div>
          </div>
          <div class="mb-3">
            <div id="errorMsg" class="text-danger small"></div>
            <div id="successMsg" class="text-success small"></div>
          </div>
          <button type="submit" class="btn btn-primary btn-register">
            <i class="fas fa-check"></i> 立即注册
          </button>
          <div class="text-center mt-3">
            <span class="text-muted">已有账号？</span>
            <a href="${pageContext.request.contextPath}/user/login" class="text-decoration-none">
              立即登录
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
        // 清除错误信息
        $('input').focus(function () {
          $('.invalid-feedback').text('');
          $('#errorMsg').text('');
          $('#successMsg').text('');
        });

        // 表单提交处理
        $('#registerForm').submit(function (e) {
          e.preventDefault();

          var studentId = $('#studentId').val().trim();
          var username = $('#username').val().trim();
          var password = $('#password').val();
          var confirmPassword = $('#confirmPassword').val();
          var phone = $('#phone').val().trim();

          // 前端验证
          var isValid = true;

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
                $('#successMsg').text(result.message);
                // 2秒后跳转到登录页
                setTimeout(function () {
                  window.location.href = '${pageContext.request.contextPath}/user/login';
                }, 2000);
              } else {
                // 注册失败
                $('#errorMsg').text(result.message);
              }
            },
            error: function () {
              $('#errorMsg').text('注册失败，请稍后重试');
            }
          });
        });
      });
    </script>
  </body>

  </html>