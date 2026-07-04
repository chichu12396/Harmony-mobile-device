# 基于 HarmonyOS 与 Spring Boot 的票务系统

一款基于 **HarmonyOS NEXT（ArkUI + ArkTS）** 与 **Spring Boot** 构建的全栈票务系统（大麦风格），实现了演出浏览、影院检索、在线选座、订单生成及评价在内的完整票务闭环服务。前端严格遵循 **MVVM** 架构模式，后端基于经典的 **Entity / Mapper / Service / Controller** 四层架构，并采用"以端为基准（UI-Driven Design）"的逆向设计思路，实现前端模型、后端实体类、数据库表结构三者的 1:1:1 对齐。

---

## 技术栈

| 层级 | 技术选型 |
|---|---|
| 前端平台 | HarmonyOS NEXT |
| 前端语言 | ArkTS |
| 前端 UI 框架 | ArkUI（声明式 UI） |
| 前端 IDE | DevEco Studio |
| 前端架构模式 | MVVM（Model-View-ViewModel） |
| 后端框架 | Spring Boot |
| 后端持久层 | MyBatis |
| 后端 IDE | Eclipse（+ Spring Tool Suite） |
| 数据库 | MySQL |

## 目录结构

```
.
├── ticketing-frontend/       # HarmonyOS ArkTS 前端工程（DevEco Studio）
├── ticketing-backend/        # Spring Boot 后端工程
├── *.sql                     # 建表脚本
└── _大麦_课程设计报告.pdf     # 课程设计报告
```

## 系统架构

### 前端 MVVM 架构

- **View（视图层）**：由 ArkUI 组件（NavDestination、List、Stack 等）构成，只负责数据绑定与用户交互事件捕获，不含业务计算。
- **ViewModel（视图模型层）**：连接视图与数据的桥梁，处理用户交互、发起网络请求、将数据转换为视图所需状态。
- **Model（模型层）**：定义数据结构接口，作为前端的"唯一真理"，与后端实体类、数据库表结构严格对齐。

### 后端四层架构

```
Controller（接口层） → Service/ServiceImpl（业务逻辑层） → Mapper（持久层） → MySQL
```

- **Entity**：贫血模型，仅含属性与 Getter/Setter，与数据库字段 1:1 对齐
- **Mapper**：纯 Java 接口，通过 `@Select`/`@Insert` 等注解编写 SQL，由 MyBatis 动态生成代理实现
- **Service/ServiceImpl**：核心业务逻辑与规则校验，强事务操作（如扣库存 + 生成订单）通过 `@Transactional` 保证原子性
- **Controller**：通过 `@RestController` 暴露 RESTful 接口，统一封装 `Result<T>` 响应体

## 核心功能模块

### 前端四大主界面

| 模块 | 说明 |
|---|---|
| 首页（HomeView） | 城市选择、搜索、分类金刚区、推荐演出/热映电影瀑布流 |
| 影院·场馆（VenueView） | 场馆检索、按城市/类型过滤 |
| 票夹（OrderList） | 订单状态过滤（全部/待付款/待观演/待评价）、退票、去评价 |
| 我的（UserView） | 账户信息、订单角标统计、观演人/地址管理入口 |

### 关键子流程

- **登录注册**：手机号 + 验证码快捷登录
- **演出详情 → 选座 → 结算**：详情页按分类（电影/演唱会）智能分支路由，选座引擎采用"物理模板 + 动态状态注入"算法渲染真实座位图
- **影院排期三级联动**：影片 → 日期 → 场次级联选择
- **评价反馈**：五星评分 + 文本评论 + 快捷标签

## 数据库设计

系统共设计 8 张核心数据表，与前端 Model、后端 Entity 严格对齐：

| 表名 | 说明 |
|---|---|
| `user` | 用户主表 |
| `attendee` | 实名观演人表 |
| `venue` | 场馆/影院表 |
| `event` | 演出活动表 |
| `show_session` | 排期场次表 |
| `seat` | 物理座位表 |
| `orders` | 订单主表（主键 BIGINT，兼容 13 位时间戳订单号） |
| `ticket` | 票务明细表 |

---

## 环境要求

| 依赖 | 版本建议 |
|---|---|
| DevEco Studio | 最新版（支持 HarmonyOS NEXT / API 9+） |
| HarmonyOS SDK / 模拟器 | 与 DevEco Studio 配套版本 |
| JDK | 8+ |
| Eclipse + Spring Tool Suite | 最新版（或使用 IDEA / Maven 命令行代替） |
| MySQL | 5.7 / 8.0 |
| Maven | 3.6+ |

---

## 启动说明

### 1. 准备数据库

1. 启动本地 MySQL 服务
2. 创建数据库：

   ```sql
   CREATE DATABASE ticketing DEFAULT CHARACTER SET utf8mb4;
   ```

3. 导入建表脚本：

   ```bash
   mysql -u root -p ticketing < xxx.sql
   ```

### 2. 启动后端

1. 用 Eclipse（或 IDEA / 命令行）打开 `ticketing-backend` 工程
2. 修改 `application.yml` 中的数据库连接信息：

   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://localhost:3306/ticketing?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
       username: root
       password: 你的密码
   ```

3. 启动 Spring Boot 主类，默认监听端口 `8080`

### 3. 启动前端（HarmonyOS）

1. 使用 DevEco Studio 打开 `ticketing-frontend` 工程
2. 等待依赖同步（`ohpm install` 或 IDE 自动同步）
3. 配置本地明文网络访问（重要，见下方"常见问题"）
4. 选择 HarmonyOS 模拟器或真机，点击运行

### 4. 联调地址配置

前端模拟器访问宿主机本地服务时，通常使用 `10.0.2.2` 代替 `localhost`。在前端网络请求工具类（HttpUtil）中确认后端基础地址配置正确，例如：

```
http://10.0.2.2:8080/api
```

---

## 常见问题排查

### 1. HarmonyOS 请求被拦截 / 网络请求失败

HarmonyOS API 9 以上默认**禁止明文 HTTP 请求**。需要：

1. 在项目 `resources` 目录下配置 `network_config.json`：

   ```json
   {
     "network-security-config": {
       "cleartext-traffic-permitted": true
     }
   }
   ```

2. 在 `module.json5` 中声明对应的网络安全配置引用及 `ohos.permission.INTERNET` 权限。

### 2. 后端报 `Unknown column 'xxx'` 等 SQL 错误

说明前端模型、后端 Entity、数据库表字段未对齐。请以前端 UI 实际需要展示的字段为基准，反向检查/调整数据库表结构与后端 Entity 定义，保持三者 1:1:1 一致。

### 3. ArkTS 编译报错（严格模式空值/类型问题）

ArkTS 严格模式下，凡是可能为 `undefined` 的变量参与数组操作（如 `indexOf`、`push`）都需要提前做空值校验或类型断言（`as string`），否则编译器会直接报错阻断构建。

### 4. 后端连不上数据库

检查 MySQL 服务是否启动、端口是否为默认 `3306`、`application.yml` 中用户名密码是否正确。

---

## 未来规划

- 引入 Redis 缓存与消息队列（MQ），应对高并发抢票场景
- 探索 HarmonyOS 分布式特性，实现"跨设备购票流转"（如手机选座、平板支付）
- 接入真实第三方支付网关

---

## 备注

- 完整设计文档、模块详细说明及运行效果截图见 `_大麦_课程设计报告.pdf`
- 请勿将数据库密码、签名证书等敏感信息提交到公开仓库中
