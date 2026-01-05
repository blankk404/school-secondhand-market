package com.school.market.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;

/**
 * 用户实体类
 */
@Data
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    private Integer id;

    /**
     * 登录账号/学号
     */
    private String username;

    /**
     * 学号
     */
    private String studentId;

    /**
     * 加密密码
     */
    private String password;

    /**
     * 手机号
     */
    private String phone;

    /**
     * 收货地址
     */
    private String address;

    /**
     * 注册时间
     */
    private Date createTime;

    /**
     * 头像路径
     */
    private String avatarPath;

}
