-- ==============================================
-- 1. 创建数据库（若不存在
-- ==============================================
CREATE DATABASE IF NOT EXISTS campus_second_hand
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE campus_second_hand;

-- ==============================================
-- 2. 商品品类字典表（goods_category）
-- 说明：存储固定品类，便于统一管理，后续修改品类仅需改此表
-- ==============================================
DROP TABLE IF EXISTS `goods_category`;
CREATE TABLE `goods_category` (
                                  `id` TINYINT PRIMARY KEY AUTO_INCREMENT COMMENT '品类ID（主键）',
                                  `category_name` VARCHAR(20) NOT NULL UNIQUE COMMENT '品类名称（学习资料、电子产品、生活用品、服装饰品）',
                                  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) COMMENT '商品品类字典表';

-- ==============================================
-- 3. 用户表（user）
-- ==============================================
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
                        `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
                        `username` VARCHAR(50) NOT NULL COMMENT '用户名',
                        `student_id` VARCHAR(20) NOT NULL UNIQUE COMMENT '学号',
                        `password` VARCHAR(100) NOT NULL COMMENT '加密密码（建议MD5/BCrypt）',
                        `phone` VARCHAR(11) NOT NULL UNIQUE COMMENT '手机号',
                        `address` VARCHAR(200) DEFAULT '' COMMENT '收货地址',
                        `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
                        `avatar_path` VARCHAR(255) DEFAULT '/static/avatar/default_avatar.jpg' COMMENT '头像存储路径（默认系统头像）'
) COMMENT '用户表';

-- ==============================================
-- 4. 商品表（goods）
-- 说明：通过category_id关联品类字典表，无审核状态
-- ==============================================
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods` (
                         `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
                         `goods_title` VARCHAR(100) NOT NULL COMMENT '商品标题',
                         `price` DECIMAL(8,2) NOT NULL COMMENT '二手价格',
                         `original_price` DECIMAL(8,2) DEFAULT 0 COMMENT '原价（对比展示）',
                         `category_id` TINYINT NOT NULL DEFAULT 1 COMMENT '品类ID（关联goods_category表）',
                         `description` TEXT COMMENT '商品描述（卖家填写）',
                         `img_path` VARCHAR(200) DEFAULT '' COMMENT '商品图片本地存储路径',
                         `seller_id` INT NOT NULL COMMENT '卖家ID（关联用户表）',
                         `status` TINYINT DEFAULT 1 COMMENT '1-已上架 2-已售出 3-已下架',
                         `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    -- 外键关联
                         FOREIGN KEY (`category_id`) REFERENCES `goods_category`(`id`),
                         FOREIGN KEY (`seller_id`) REFERENCES `user`(`id`)
) COMMENT '商品表';

-- ==============================================
-- 5. 订单表（order_info）
DROP TABLE IF EXISTS `order_info`;
CREATE TABLE `order_info` (
                              `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
                              `order_no` VARCHAR(30) NOT NULL UNIQUE COMMENT '订单编号（如20251208001）',
                              `goods_id` INT NOT NULL COMMENT '商品ID（关联商品表）',
                              `buyer_id` INT NOT NULL COMMENT '买家ID（关联用户表）',
                              `seller_id` INT NOT NULL COMMENT '卖家ID（关联用户表）',
                              `total_price` DECIMAL(8,2) NOT NULL COMMENT '订单金额',
                              `receive_address` VARCHAR(200) NOT NULL COMMENT '买家收货地址（下单时填充，可修改）',
                              `receive_phone` VARCHAR(11) NOT NULL COMMENT '买家联系电话（下单时填充，可修改）',
                              `seller_delivery_address` VARCHAR(200) DEFAULT NULL COMMENT '卖家发货地址',
                              `seller_delivery_phone` VARCHAR(11) DEFAULT NULL COMMENT '卖家发货联系电话',
                              `delivery_type` TINYINT DEFAULT 1 COMMENT '发货方式： 1-自配送 2-寄快递',
                              `express_company` VARCHAR(20) DEFAULT NULL COMMENT '快递公司（如中通/顺丰，仅寄快递时填写）',
                              `express_no` VARCHAR(50) DEFAULT NULL COMMENT '快递单号（仅寄快递时填写）',
                              `status` TINYINT DEFAULT 0 COMMENT '0-待付款 1-待发货 2-待收货 3-已完成 4-已取消',
                              `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
                              `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '状态更新时间',
    -- 外键关联
                              FOREIGN KEY (`goods_id`) REFERENCES `goods`(`id`),
                              FOREIGN KEY (`buyer_id`) REFERENCES `user`(`id`),
                              FOREIGN KEY (`seller_id`) REFERENCES `user`(`id`)
) COMMENT '订单表';

-- ==============================================
-- 6. 物流表（logistics）
-- 说明：物流单号选填，一对一关联订单表
-- ==============================================
DROP TABLE IF EXISTS `logistics`;
CREATE TABLE `logistics` (
                             `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '物流ID',
                             `order_id` INT NOT NULL UNIQUE COMMENT '订单ID（关联订单表，一对一）',
                             `logistics_no` VARCHAR(50) DEFAULT '' COMMENT '物流单号（选填，适配自提场景）',
                             `status` TINYINT DEFAULT 0 COMMENT '0-待配送 1-配送中 2-已送达',
                             `courier` VARCHAR(20) DEFAULT '' COMMENT '配送员（模拟）',
                             `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '物流更新时间',
    -- 外键关联订单表
                             FOREIGN KEY (`order_id`) REFERENCES `order_info`(`id`)
) COMMENT '物流表';



-- ==============================================
-- 7. 订单评价表（新增核心表）
-- 说明：支持买家/卖家分别评价，关联订单ID和评价人ID
-- ==============================================
DROP TABLE IF EXISTS `order_evaluation`;
CREATE TABLE `order_evaluation` (
                                    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '评价ID',
                                    `order_id` INT NOT NULL COMMENT '订单ID（关联订单表）',
                                    `evaluator_id` INT NOT NULL COMMENT '评价人ID（关联用户表）',
                                    `evaluator_role` TINYINT NOT NULL COMMENT '1-买家评价卖家 2-卖家评价买家',
                                    `score` TINYINT NOT NULL COMMENT '评分（1-5星）',
                                    `content` TEXT COMMENT '评价内容（可选）',
                                    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '评价时间',
    -- 外键关联
                                    FOREIGN KEY (`order_id`) REFERENCES `order_info`(`id`),
                                    FOREIGN KEY (`evaluator_id`) REFERENCES `user`(`id`),
    -- 唯一约束：一个订单中，一个角色只能评价一次（避免重复评价）
                                    UNIQUE KEY `uk_order_role` (`order_id`, `evaluator_role`)
) COMMENT '订单评价表';


-- 新增商品评论表
DROP TABLE IF EXISTS `goods_comment`;
CREATE TABLE `goods_comment` (
                                 `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '评论ID',
                                 `goods_id` INT NOT NULL COMMENT '商品ID（关联商品表）',
                                 `user_id` INT NOT NULL COMMENT '评论人ID（关联用户表）',
                                 `parent_id` INT NOT NULL DEFAULT 0 COMMENT '父评论ID：0=一级评论，>0=回复该ID的评论',
                                 `content` TEXT NOT NULL COMMENT '评论/回复内容',
                                 `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
                                 `is_deleted` TINYINT DEFAULT 0 COMMENT '0-未删除 1-已删除（软删除）',
    -- 外键关联
                                 FOREIGN KEY (`goods_id`) REFERENCES `goods`(`id`),
                                 FOREIGN KEY (`user_id`) REFERENCES `user`(`id`)
) COMMENT '商品评论/回复表';

-- 商品图片表（一个商品对应多条图片记录）
DROP TABLE IF EXISTS `goods_image`;
CREATE TABLE `goods_image` (
  `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '图片ID',
  `goods_id` INT NOT NULL COMMENT '关联的商品ID',
  `img_path` VARCHAR(255) NOT NULL COMMENT '图片存储路径（如/static/goods/1/1.png）',
  `sort` TINYINT DEFAULT 0 COMMENT '图片排序（0-默认，数字越小越靠前）',
  -- 外键关联商品表
  FOREIGN KEY (`goods_id`) REFERENCES `goods`(`id`) ON DELETE CASCADE -- 商品删除时，图片也删除
) COMMENT '商品多图片表';

-- 给goods_id加索引，提升查询速度
ALTER TABLE `goods_image` ADD INDEX idx_goods_id (`goods_id`);


-- 商品收藏表（用户-商品收藏关联）
DROP TABLE IF EXISTS `goods_collection`;
CREATE TABLE `goods_collection` (
  `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` INT NOT NULL COMMENT '收藏人ID（关联用户表）',
  `goods_id` INT NOT NULL COMMENT '被收藏的商品ID（关联商品表）',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  -- 唯一约束：一个用户只能收藏同一个商品一次（避免重复收藏）
  UNIQUE KEY `uk_user_goods` (`user_id`, `goods_id`),
  -- 外键关联（商品/用户删除时，自动删除收藏记录）
  FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`goods_id`) REFERENCES `goods`(`id`) ON DELETE CASCADE
) COMMENT '商品收藏表';

-- 加索引提升查询速度（用户查自己的收藏列表时常用）
ALTER TABLE `goods_collection` ADD INDEX idx_user_id (`user_id`);


DROP TABLE IF EXISTS `chat_message`;
CREATE TABLE `chat_message` (
  `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '消息ID',
  `sender_id` INT NOT NULL COMMENT '发送者ID（关联user表）',
  `receiver_id` INT NOT NULL COMMENT '接收者ID（关联user表）',
  `content` TEXT NOT NULL COMMENT '消息内容（文字）',
  `is_read` TINYINT DEFAULT 0 COMMENT '0-未读 1-已读',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  -- 外键：用户删除时，消息也删除
  FOREIGN KEY (`sender_id`) REFERENCES `user`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`receiver_id`) REFERENCES `user`(`id`) ON DELETE CASCADE,
  -- 索引：提升聊天记录查询速度
  INDEX idx_sender_receiver (`sender_id`, `receiver_id`),
  INDEX idx_receiver (`receiver_id`)
) COMMENT '用户聊天消息表';


-- ==============================================
-- 初始化数据
-- ==============================================

-- 插入商品品类数据（如果不存在）
INSERT INTO goods_category (id, category_name) VALUES 
(1, '学习资料'),
(2, '电子产品'),
(3, '生活用品'),
(4, '服装饰品')
ON DUPLICATE KEY UPDATE category_name = VALUES(category_name);
