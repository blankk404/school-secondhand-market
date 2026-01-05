package com.school.market.service.impl;

import com.school.market.entity.User;
import com.school.market.mapper.UserMapper;
import com.school.market.service.UserService;
import com.school.market.util.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

/**
 * 用户Service实现类
 */
@Service
public class UserServiceImpl implements UserService {

  @Autowired
  private UserMapper userMapper;

  /**
   * 用户注册
   * 1. 验证学号、用户名和手机号是否已存在
   * 2. 对密码进行MD5加密
   * 3. 插入数据库
   */
  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean register(User user) throws Exception {
    // 1. 检查学号是否已存在
    User existUser = userMapper.selectByStudentId(user.getStudentId());
    if (existUser != null) {
      throw new Exception("学号已被注册");
    }

    // 2. 检查用户名是否已存在
    existUser = userMapper.selectByUsername(user.getUsername());
    if (existUser != null) {
      throw new Exception("用户名已存在");
    }

    // 3. 检查手机号是否已存在
    existUser = userMapper.selectByPhone(user.getPhone());
    if (existUser != null) {
      throw new Exception("手机号已被注册");
    }

    // 3. 对密码进行MD5加密
    String encryptedPassword = MD5Util.encrypt(user.getPassword());
    user.setPassword(encryptedPassword);

    // 4. 设置注册时间
    user.setCreateTime(new Date());

    // 5. 插入数据库
    int result = userMapper.insert(user);
    return result > 0;
  }

  /**
   * 用户登录
   * 1. 根据学号查询用户
   * 2. 验证密码是否正确（对输入的密码加密后与数据库中的密码比对）
   */
  @Override
  public User login(String studentId, String password) {
    // 1. 根据学号查询用户
    User user = userMapper.selectByStudentId(studentId);
    if (user == null) {
      return null;
    }

    // 2. 验证密码（将输入的密码加密后与数据库密码对比）
    String encryptedPassword = MD5Util.encrypt(password);
    if (encryptedPassword.equals(user.getPassword())) {
      // 登录成功，清空密码字段（不返回给前端）
      user.setPassword(null);
      return user;
    }

    return null;
  }

  /**
   * 根据ID查询用户
   */
  @Override
  public User getUserById(Integer id) {
    return userMapper.selectById(id);
  }

  /**
   * 更新用户信息
   */
  @Override
  @Transactional(rollbackFor = Exception.class)
  public boolean updateUser(User user) {
    // 如果要更新密码，需要加密
    if (user.getPassword() != null && !user.getPassword().isEmpty()) {
      String encryptedPassword = MD5Util.encrypt(user.getPassword());
      user.setPassword(encryptedPassword);
    }
    int result = userMapper.update(user);
    return result > 0;
  }

}
