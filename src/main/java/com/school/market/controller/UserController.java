package com.school.market.controller;

import com.school.market.common.Result;
import com.school.market.entity.User;
import com.school.market.service.UserService;
import com.school.market.util.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.ServletContext;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * 用户Controller
 * 处理用户注册、登录、退出等功能
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 跳转到登录页面
     */
    @GetMapping("/login")
    public String loginPage() {
        return "user/login";
    }

    /**
     * 跳转到注册页面
     */
    @GetMapping("/register")
    public String registerPage() {
        return "user/register";
    }

    /**
     * 处理登录请求
     *
     * @param studentId 学号
     * @param password  密码
     * @param session   HttpSession
     * @return 统一响应结果
     */
    @PostMapping("/doLogin")
    @ResponseBody
    public Result<User> doLogin(@RequestParam("studentId") String studentId,
                                @RequestParam("password") String password,
                                HttpSession session) {
        // 1. 验证参数
        if (studentId == null || studentId.trim().isEmpty()) {
            return Result.error("学号不能为空");
        }
        if (password == null || password.trim().isEmpty()) {
            return Result.error("密码不能为空");
        }

        // 2. 调用Service进行登录验证
        User user = userService.login(studentId.trim(), password);

        // 3. 判断登录结果
        if (user != null) {
            // 登录成功，将用户信息存入Session
            session.setAttribute("currentUser", user);
            return Result.success("登录成功", user);
        } else {
            return Result.error("学号或密码错误");
        }
    }

    /**
     * 处理注册请求
     *
     * @param user 用户对象（studentId、username、password、phone）
     * @return 统一响应结果
     */
    @PostMapping("/doRegister")
    @ResponseBody
    public Result<String> doRegister(User user) {
        // 1. 验证参数
        if (user.getStudentId() == null || user.getStudentId().trim().isEmpty()) {
            return Result.error("学号不能为空");
        }
        if (user.getUsername() == null || user.getUsername().trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
            return Result.error("密码不能为空");
        }
        if (user.getPhone() == null || user.getPhone().trim().isEmpty()) {
            return Result.error("手机号不能为空");
        }

        // 2. 验证学号格式（最多20个字符）
        if (user.getStudentId().trim().length() > 20) {
            return Result.error("学号长度不能超过20个字符");
        }

        // 3. 验证手机号格式（11位数字）
        if (!user.getPhone().matches("^1[3-9]\\d{9}$")) {
            return Result.error("手机号格式不正确");
        }

        // 3. 调用Service进行注册
        try {
            boolean success = userService.register(user);
            if (success) {
                return Result.success("注册成功，请登录");
            } else {
                return Result.error("注册失败，请稍后重试");
            }
        } catch (Exception e) {
            // 捕获Service抛出的异常（如用户名已存在、手机号已注册等）
            return Result.error(e.getMessage());
        }
    }

    /**
     * 退出登录
     *
     * @param session HttpSession
     * @return 重定向到欢迎页
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // 清空Session
        session.invalidate();
        // 重定向到欢迎页
        return "redirect:/welcome";
    }

    /**
     * 获取当前登录用户信息
     *
     * @param session HttpSession
     * @return 用户对象
     */
    @GetMapping("/current")
    @ResponseBody
    public Result<User> getCurrentUser(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user != null) {
            // 重新从数据库查询最新的用户信息
            User latestUser = userService.getUserById(user.getId());
            if (latestUser != null) {
                // 清空密码字段
                latestUser.setPassword(null);
                // 更新session中的用户信息
                session.setAttribute("currentUser", latestUser);
                return Result.success(latestUser);
            }
        }
        return Result.error(401, "未登录");
    }

    /**
     * 上传头像
     *
     * @param avatar  头像文件
     * @param session HttpSession
     * @return 头像路径
     */
    @PostMapping("/uploadAvatar")
    @ResponseBody
    public Result<String> uploadAvatar(@RequestParam("avatar") MultipartFile avatar,
                                       HttpSession session) {
        // 1. 验证用户是否登录
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 2. 验证文件是否为空
        if (avatar.isEmpty()) {
            return Result.error("请选择要上传的图片");
        }

        // 3. 验证文件类型
        String originalFilename = avatar.getOriginalFilename();
        if (originalFilename == null || !isImageFile(originalFilename)) {
            return Result.error("只支持图片格式（jpg、jpeg、png、gif）");
        }

        // 4. 验证文件大小（最大2MB）
        if (avatar.getSize() > 2 * 1024 * 1024) {
            return Result.error("图片大小不能超过2MB");
        }

        try {
            // 5. 生成唯一文件名
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String newFileName = UUID.randomUUID().toString() + fileExtension;

            // 6. 获取上传目录的真实路径
            ServletContext servletContext = session.getServletContext();
            String uploadPath = servletContext.getRealPath("/static/avatar/");

            // 7. 确保目录存在
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // 8. 保存文件
            File destFile = new File(uploadPath + newFileName);
            avatar.transferTo(destFile);

            // 9. 更新数据库中的头像路径
            String avatarPath = "/static/avatar/" + newFileName;
            User updateUser = new User();
            updateUser.setId(user.getId());
            updateUser.setAvatarPath(avatarPath);
            userService.updateUser(updateUser);

            // 10. 更新session中的用户信息
            user.setAvatarPath(avatarPath);
            session.setAttribute("currentUser", user);

            return Result.success("头像上传成功", avatarPath);
        } catch (IOException e) {
            e.printStackTrace();
            return Result.error("头像上传失败：" + e.getMessage());
        }
    }

    /**
     * 更新个人信息
     *
     * @param username 用户名
     * @param phone    手机号
     * @param address  收货地址
     * @param session  HttpSession
     * @return 统一响应结果
     */
    @PostMapping("/updateProfile")
    @ResponseBody
    public Result<String> updateProfile(@RequestParam("username") String username,
                                        @RequestParam("phone") String phone,
                                        @RequestParam(value = "address", required = false) String address,
                                        HttpSession session) {
        // 1. 验证用户是否登录
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 2. 验证参数
        if (username == null || username.trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        if (phone == null || phone.trim().isEmpty()) {
            return Result.error("手机号不能为空");
        }
        if (!phone.matches("^1[3-9]\\d{9}$")) {
            return Result.error("手机号格式不正确");
        }

        // 3. 检查用户名是否被其他用户使用
        if (!username.equals(user.getUsername())) {
            User existUser = userService.getUserById(user.getId());
            if (existUser != null && !existUser.getUsername().equals(username)) {
                // 用户名发生变化，需要检查是否已存在
                // 注意：这里简化处理，实际应该添加按用户名查询且排除当前用户的方法
            }
        }

        // 4. 更新用户信息
        User updateUser = new User();
        updateUser.setId(user.getId());
        updateUser.setUsername(username.trim());
        updateUser.setPhone(phone.trim());
        updateUser.setAddress(address != null ? address.trim() : "");

        boolean success = userService.updateUser(updateUser);
        if (success) {
            // 更新session中的用户信息
            user.setUsername(username.trim());
            user.setPhone(phone.trim());
            user.setAddress(address != null ? address.trim() : "");
            session.setAttribute("currentUser", user);
            return Result.success("保存成功");
        } else {
            return Result.error("保存失败");
        }
    }

    /**
     * 修改密码
     *
     * @param oldPassword 原密码
     * @param newPassword 新密码
     * @param session     HttpSession
     * @return 统一响应结果
     */
    @PostMapping("/updatePassword")
    @ResponseBody
    public Result<String> updatePassword(@RequestParam("oldPassword") String oldPassword,
                                         @RequestParam("newPassword") String newPassword,
                                         HttpSession session) {
        // 1. 验证用户是否登录
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 2. 验证参数
        if (oldPassword == null || oldPassword.trim().isEmpty()) {
            return Result.error("原密码不能为空");
        }
        if (newPassword == null || newPassword.trim().isEmpty()) {
            return Result.error("新密码不能为空");
        }
        if (newPassword.length() < 6) {
            return Result.error("新密码至少6位");
        }

        // 3. 验证原密码是否正确
        User dbUser = userService.getUserById(user.getId());
        String encryptedOldPassword = MD5Util.encrypt(oldPassword);
        if (!encryptedOldPassword.equals(dbUser.getPassword())) {
            return Result.error("原密码错误");
        }

        // 4. 更新密码
        User updateUser = new User();
        updateUser.setId(user.getId());
        updateUser.setPassword(newPassword); // Service层会自动加密

        boolean success = userService.updateUser(updateUser);
        if (success) {
            return Result.success("密码修改成功");
        } else {
            return Result.error("密码修改失败");
        }
    }

    /**
     * 判断是否为图片文件
     *
     * @param filename 文件名
     * @return true表示是图片文件
     */
    private boolean isImageFile(String filename) {
        String lowerFilename = filename.toLowerCase();
        return lowerFilename.endsWith(".jpg") ||
                lowerFilename.endsWith(".jpeg") ||
                lowerFilename.endsWith(".png") ||
                lowerFilename.endsWith(".gif");
    }

}
