# 简易商城前端

Vue 3 + Vite 前端，界面使用最简单的白底、灰边框和单一主色。

## 启动

```bash
npm install
npm run dev
```

开发服务运行在 `http://localhost:5174`，`vite.config.js` 把 `/api` 代理到 `http://localhost:8080`，所以浏览器只需要访问 5174，不用处理跨域。

## 目录

- `src/views/`：商品列表、商品详情、登录、购物车、结算、订单等页面
- `src/stores/cart.js`：Pinia 购物车状态，商品列表页和详情页调用它加购，结算页复用购物车明细和总价
- `src/api.js`、`src/request.js`：接口封装与 Axios 实例
- `src/router.js`：路由，未知地址跳转到 404 页面
- `src/auth.js`：登录状态与 token 的本地存储
- `src/styles.css`：全局样式

## 构建

```bash
npm run build
```
