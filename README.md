## 校园二手市场交易与物流配送系统（SSM · JSP · WAR）

本项目是一个面向校园场景的二手交易与物流/交易流程演示系统，采用传统 SSM（Spring + Spring MVC + MyBatis）架构，前端使用 JSP + Bootstrap + jQuery，打包为 WAR 部署到 Tomcat。

---

## 功能概览

- **用户与会话**
  - 注册/登录/退出登录（Session：`currentUser`）
  - 个人资料维护（用户名/手机号/收货地址）
  - 头像上传（保存到 Web 容器实际部署目录的 `static/avatar/`）
  - 登录拦截（未登录访问受保护资源会重定向到 `/welcome`）

- **商品**
  - 发布商品（支持多图上传，保存到 `static/goods/`）
  - 商品详情、编辑、上架/下架、删除
  - 在售商品列表与搜索（分类筛选 + 关键词）
  - 收藏/取消收藏
  - 评论/回复

- **订单与物流**
  - 创建订单、模拟支付、取消订单、确认收货
  - 卖家发货（自配送/快递：快递公司+单号）
  - 自配送确认送达
  - 买家/卖家订单列表、待发货/物流相关列表

- **评价**
  - 订单评价（支持角色区分：买家评卖家 / 卖家评买家）
  - 查询收到的评价、查询订单评价、检查是否已评价

- **聊天**
  - 发送消息、拉取历史记录、最近联系人列表
  - 标记已读、未读数统计

---

## 技术栈与版本（以工程依赖为准）

- **后端**
  - Spring Framework `6.0.11`
  - Spring MVC `6.0.11`
  - MyBatis `3.5.13` + mybatis-spring `3.0.2`
  - Druid `1.2.18`
  - PageHelper `5.3.3`
  - Jackson `2.15.2`
  - 日志：SLF4J `2.0.7` + Logback `1.4.8`

- **Web / 容器**
  - Jakarta Servlet `5.0.0`（对应 Tomcat 10+）
  - JSP / JSTL（Jakarta）

- **前端**
  - JSP + Bootstrap `5.1.3`（CDN）+ jQuery `3.6.0`（CDN）+ Font Awesome（CDN）

- **构建**
  - Maven（WAR 打包）

> 说明：Spring Framework 6 的运行时最低要求为 Java 17；请使用 **JDK 17+** 进行本地开发/运行与部署。
>
> 另外：当前 `pom.xml` 的 `maven.compiler.source/target` 仍为 `11`，若你在构建时遇到版本相关报错，建议将其调整为 `17`（或使用 Maven Toolchains 锁定编译 JDK）。

---

## 目录结构

```text
school-secondhand-market/
├─ src/main/java/com/school/market/
│  ├─ controller/                 # Web层：用户/商品/订单/聊天/评价/页面跳转
│  ├─ service/ + service/impl/    # 业务层
│  ├─ mapper/                     # MyBatis Mapper接口
│  ├─ entity/                     # 实体
│  ├─ interceptor/                # 登录拦截器
│  ├─ common/                     # 统一响应 Result
│  └─ util/                       # 工具（如 MD5）
├─ src/main/resources/
│  ├─ mapper/                     # MyBatis XML 映射
│  ├─ db.properties               # 数据源配置
│  ├─ mybatis-config.xml
│  ├─ spring-context.xml
│  ├─ spring-mvc.xml
│  └─ logback.xml
├─ src/main/webapp/
│  ├─ index.jsp                   # 默认重定向到 /welcome
│  ├─ static/                     # 静态资源与上传落盘目录（avatar/goods/js/...）
│  └─ WEB-INF/
│     ├─ views/                   # JSP 视图
│     └─ web.xml
├─ database.sql                   # 建库建表脚本
└─ pom.xml
```

---

## 环境准备

- **JDK**：17+
- **Maven**：3.6+
- **MySQL**：8.0+
- **Tomcat**：10+（Jakarta EE）
- **IDE**：IntelliJ IDEA / Eclipse（可选）

---

## 数据库初始化

### 1) 建库建表

脚本 `database.sql` 会创建数据库并建表，默认数据库名为 **`campus_second_hand`**：

```bash
mysql -u root -p < database.sql
```

### 2) 表结构说明（核心表）

- **`goods_category`**：商品品类字典
- **`user`**：用户（含学号、手机号唯一约束、头像路径）
- **`goods`**：商品（状态：上架/售出/下架）
- **`goods_image`**：商品多图（可级联删除）
- **`goods_collection`**：收藏关系（用户-商品唯一约束）
- **`goods_comment`**：评论/回复（软删除字段）
- **`order_info`**：订单（支付/发货/收货/取消等状态）
- **`logistics`**：物流（与订单一对一）
- **`order_evaluation`**：订单评价（按角色唯一约束）
- **`chat_message`**：聊天消息（已读标记、索引优化）

> 脚本默认会初始化商品分类；不强制包含“预置测试账号/样例商品”，首次使用请自行注册账号并发布商品。

---

## 配置说明

- **数据库连接**：`src/main/resources/db.properties`
  - `jdbc.url` 默认指向 `campus_second_hand`
  - `jdbc.username` / `jdbc.password` 请按本机环境修改

- **Spring（IOC/事务/MyBatis）**：`src/main/resources/spring-context.xml`
- **Spring MVC（视图解析/静态资源/拦截器/上传）**：`src/main/resources/spring-mvc.xml`
- **MyBatis 全局配置（驼峰/分页插件/日志）**：`src/main/resources/mybatis-config.xml`
- **Web 部署描述符**：`src/main/webapp/WEB-INF/web.xml`
- **日志**：`src/main/resources/logback.xml`
  - 控制台输出 + 文件输出（默认写入 `logs/` 目录）

---

## 本地构建与部署

### 1) 构建 WAR

```bash
mvn clean package
```

构建产物：`target/school-secondhand-market.war`

### 2) 部署到 Tomcat 10+

- 将 WAR 复制到 Tomcat 的 `webapps/` 目录，或在 IDE 中配置 Artifact 部署
- 启动 Tomcat
- 访问（以默认端口 8080 为例）：
  - `http://localhost:8080/school-secondhand-market/`（会由 `index.jsp` 重定向到 `/welcome`）

> 上下文路径取决于 WAR 文件名与 Tomcat 配置；若你改了 `finalName` 或部署路径，请同步调整访问地址。

---

## 主要路由（便于联调/验收）

### 页面

- **欢迎页**：`GET /welcome`
- **首页**：`GET /` 或 `GET /home`
- **我的闲置**：`GET /myItems`
- **物流管理**：`GET /logistics`
- **订单管理**：`GET /orderManage`
- **通知中心**：`GET /notifications`
- **个人中心**：`GET /profile`

### 用户（`/user`）

- `POST /user/doRegister`
- `POST /user/doLogin`
- `GET /user/logout`
- `GET /user/current`
- `POST /user/uploadAvatar`
- `POST /user/updateProfile`
- `POST /user/updatePassword`

### 商品（`/goods`）

- `GET /goods/publish` / `POST /goods/doPublish`
- `GET /goods/detail/{id}`
- `GET /goods/edit/{id}` / `POST /goods/doEdit`
- `GET /goods/list` / `GET /goods/search`
- `GET /goods/myList`
- `POST /goods/offShelf/{id}` / `POST /goods/onShelf/{id}` / `POST /goods/delete/{id}`
- `POST /goods/toggleCollection/{id}` / `GET /goods/myCollections`
- `POST /goods/addComment`

### 订单（`/order`）

- `POST /order/create`
- `GET /order/pay/{orderId}` / `POST /order/pay`
- `POST /order/cancel` / `POST /order/receive`
- `GET /order/buyer/list` / `GET /order/seller/list`
- `GET /order/detail/{orderId}`
- `GET /order/pendingShipment` / `GET /order/shipConfirm/{orderId}` / `POST /order/ship`
- `POST /order/confirmDelivered`
- `POST /order/updateReceiveInfo`
- `GET /order/seller/logisticsList` / `GET /order/buyer/shippedList`

### 评价（`/evaluation`）

- `POST /evaluation/create`
- `GET /evaluation/received`
- `GET /evaluation/hasEvaluated`
- `GET /evaluation/byOrderId`

### 聊天（`/chat`）

- `POST /chat/sendMessage`
- `GET /chat/history`
- `GET /chat/list`
- `POST /chat/markAsRead`
- `GET /chat/unreadCount`

---

## 文件上传与静态资源说明（重要）

- 头像上传目录：`/static/avatar/`
- 商品图片上传目录：`/static/goods/`

当前实现使用 `ServletContext.getRealPath(...)` 将文件写入 **Tomcat 实际部署目录**。这在开发环境方便，但在以下场景需要注意：

- 重新部署/清理工作目录可能导致上传文件丢失
- 多实例部署不共享本地磁盘

如需生产可用，建议改为外置目录或对象存储，并在前端仅保存可访问 URL。

---

## 常见问题（FAQ）

- **启动报 `ClassNotFoundException: jakarta.servlet...`**
  - 请使用 Tomcat 10+，并确保依赖与容器 Jakarta 版本匹配。

- **数据库连接失败**
  - 核对 `db.properties`（URL/账号/密码/库名），确保 MySQL 已启动且可远程/本机连接。

- **登录后仍被重定向到 `/welcome`**
  - 登录拦截器基于 Session 中的 `currentUser` 判断；请检查登录接口是否返回成功，以及浏览器是否携带会话（同域/同端口）。

- **图片上传成功但刷新后图片丢失**
  - 上传文件落在 Tomcat 部署目录，重新部署可能被清理；建议按“文件上传说明”改为外置存储。

---

## 许可与说明

本项目用于课程/学习与演示目的。若用于生产，请补齐：权限体系、参数校验与防护、异常与审计、文件存储与安全、支付与物流对接、缓存与性能优化等。


