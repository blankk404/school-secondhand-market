package com.school.market.service;

import com.school.market.entity.User;

/**
 * 用户Service接口
 */
public interface UserService {

  /**
   * 用户注册
   * 
   * @param user 用户对象（包含username、password、phone）
   * @return 注册成功返回true，否则返回false
   * @throws Exception 注册失败时抛出异常
   */
  boolean register(User user) throws Exception;

  /**
   * 用户登录
   * 
   * @param studentId 学号
   * @param password  密码（明文）
   * @return 登录成功返回用户对象，失败返回null
   */
  User login(String studentId, String password);

  /**
   * 根据ID查询用户
   * 
   * @param id 用户ID
   * @return 用户对象
   */
  User getUserById(Integer id);

  /**
   * 更新用户信息
   * 
   * @param user 用户对象
   * @return 更新成功返回true，否则返回false
   */
  boolean updateUser(User user);

}
