# 简易商城

一个前后端分离的简易商城练习项目。界面只用最基础的白底、灰边框和一种主色，功能只保留「浏览商品 → 加入购物车 → 下单 → 查看/取消订单」这条主流程。

## 功能

- 商品列表：按名称、分类、价格区间筛选，支持分页
- 商品详情：查看价格、库存、描述
- 登录：账号密码换取 Bearer Token
- 购物车：加入商品、修改数量、删除、清空，自动计算总价
- 订单：提交订单、订单列表、订单详情、取消订单（取消后回补库存）
- 404 页面、统一响应格式、全局异常处理

## 技术栈

| 端  | 技术                                                                 |
| -- | ------------------------------------------------------------------ |
| 后端 | Java 17、Spring Boot 3.2、MyBatis Plus、Shiro、Druid、SQLite（可切换 MySQL） |
| 前端 | Vue 3、Vite 5、Vue Router、Pinia、Axios、Element Plus                   |

## 目录

```text
.
├── simple-shop-backend/     # Spring Boot 后端
│   └── src/main/resources/  # application.yml、schema-sqlite.sql、data-sqlite.sql、shiro.ini
├── simple-shop-frontend/    # Vue 3 前端
│   └── src/                 # views、stores、api.js、request.js、styles.css
├── start.bat                # Windows 一键启动
└── LICENSE
```

## 环境要求

- JDK 17 及以上
- Maven 3.6+（macOS 可执行 `brew install maven`）
- Node.js 18+ 与 npm

## 启动

后端（端口 `8080`）：

```bash
cd simple-shop-backend
mvn spring-boot:run -Dspring-boot.run.profiles=sqlite
```

前端（端口 `5174`）：

```bash
cd simple-shop-frontend
npm install
npm run dev
```

打开 `http://localhost:5174`。前端 `src/request.js` 的 `baseURL` 是相对路径 `/api`，由 `vite.config.js` 代理到 `http://localhost:8080`，所以开发时不需要处理跨域。若生产环境前后端分开部署，需要修改后端 `WebConfig.java` 的 `allowedOrigins` 为真实前端域名。

Windows 用户可在根目录执行 `start.bat` 一键启动前后端。

本地练习账号：`test` / `123456`（定义在 `simple-shop-backend/src/main/resources/shiro.ini`，仅用于本地演示，请勿用于正式环境）。

令牌签名密钥在 `application.yml` 的 `shop.auth.token-secret`，可用环境变量 `SHOP_TOKEN_SECRET` 覆盖。

切换 MySQL：先按本机环境调整 `application-mysql.yml`，再用 `-Dspring-boot.run.profiles=mysql` 启动。

## 接口

所有接口前缀为 `/api`，购物车和订单接口需携带 `Authorization: Bearer <token>`。

| 模块  | 方法                        | 路径                                                                          |
| --- | ------------------------- | --------------------------------------------------------------------------- |
| 登录  | POST                      | `/api/auth/login`                                                           |
| 商品  | GET                       | `/api/products`、`/api/products/{id}`                                        |
| 商品  | POST / PUT / DELETE       | `/api/products/add`、`/api/products/update/{id}`、`/api/products/delete/{id}` |
| 购物车 | GET / POST / PUT / DELETE | `/api/cart`、`/api/cart/items`、`/api/cart/items/{id}`                        |
| 订单  | GET / POST / PUT          | `/api/orders`、`/api/orders/{id}`、`/api/orders/{id}/cancel`                  |

商品列表支持 `name`、`category`、`minPrice`、`maxPrice`、`page`、`pageSize` 参数。统一响应结构：

```json
{ "code": 200, "message": "success", "data": {}, "page": null }
```

## 测试与构建

```bash
cd simple-shop-backend && mvn test
cd simple-shop-frontend && npm run build
```

