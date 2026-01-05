package com.school.market.mapper;

import com.school.market.entity.User;
import org.apache.ibatis.annotations.Param;

/**
 * 用户Mapper接口
 */
public interface UserMapper {

  /**
   * 根据用户名查询用户
   * 
   * @param username 用户名
   * @return 用户对象
   */
  User selectByUsername(@Param("username") String username);

  /**
   * 根据手机号查询用户
   * 
   * @param phone 手机号
   * @return 用户对象
   */
  User selectByPhone(@Param("phone") String phone);

  /**
   * 根据学号查询用户
   * 
   * @param studentId 学号
   * @return 用户对象
   */
  User selectByStudentId(@Param("studentId") String studentId);

  /**
   * 插入新用户
   * 
   * @param user 用户对象
   * @return 影响行数
   */
  int insert(User user);

  /**
   * 根据ID查询用户
   * 
   * @param id 用户ID
   * @return 用户对象
   */
  User selectById(@Param("id") Integer id);

  /**
   * 更新用户信息
   * 
   * @param user 用户对象
   * @return 影响行数
   */
  int update(User user);

}
