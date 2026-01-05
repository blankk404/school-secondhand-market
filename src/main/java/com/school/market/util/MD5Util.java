package com.school.market.util;

import java.security.MessageDigest;

/**
 * MD5加密工具类
 */
public class MD5Util {

  /**
   * MD5加密
   * 
   * @param str 待加密的字符串
   * @return 加密后的字符串（32位小写）
   */
  public static String encrypt(String str) {
    try {
      MessageDigest md = MessageDigest.getInstance("MD5");
      byte[] bytes = md.digest(str.getBytes("UTF-8"));
      StringBuilder sb = new StringBuilder();
      for (byte b : bytes) {
        String hex = Integer.toHexString(b & 0xFF);
        if (hex.length() == 1) {
          sb.append("0");
        }
        sb.append(hex);
      }
      return sb.toString();
    } catch (Exception e) {
      throw new RuntimeException("MD5加密失败", e);
    }
  }

  /**
   * 验证密码是否匹配
   * 
   * @param inputPassword 输入的密码（明文）
   * @param dbPassword    数据库中的密码（密文）
   * @return 匹配返回true，否则返回false
   */
  public static boolean verify(String inputPassword, String dbPassword) {
    String encryptedInput = encrypt(inputPassword);
    return encryptedInput.equals(dbPassword);
  }

}
