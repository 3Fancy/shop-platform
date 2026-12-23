# 简易商城后端

Spring Boot 3.2 后端服务，默认端口 8080，默认使用 SQLite。

## 启动

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=sqlite
```

默认使用 SQLite，数据库文件为 `simple-shop.db`（已加入 .gitignore，不会提交）。表结构和示例数据在 `src/main/resources/schema-sqlite.sql` 与 `data-sqlite.sql`。

切换 MySQL：

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=mysql
```

切换前请按本机环境修改 `src/main/resources/application-mysql.yml`。

## 测试

```bash
mvn test
```

## 配置说明

- `application.yml`：端口、MyBatis Plus 包名、令牌密钥与有效期
- `shiro.ini`：本地练习账号
- `WebConfig.java`：CORS 白名单与拦截器（开发时前端走 Vite 代理，跨域配置主要用于前后端分开部署的场景）
