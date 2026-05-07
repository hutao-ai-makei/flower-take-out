# Flower Take Out

Flower Take Out 是一个鲜花外卖/点餐配送系统，包含后台管理端、用户端微信小程序、骑手端微信小程序和 Spring Boot 后端服务。项目围绕商品分类、鲜花商品、套餐、购物车、地址、下单支付、订单管理、数据统计和骑手配送等业务流程展开。

## 项目结构

```text
flower-take-out/
├── database/                 # 数据库脚本和数据库设计文档
├── flower-admin-vue-ts/      # 后台管理端，Vue 2 + TypeScript + Element UI
├── flower-take-out/          # Java 后端，多模块 Maven 项目
│   ├── flower-common/        # 通用工具、异常、常量、配置属性、统一返回结果
│   ├── flower-pojo/          # Entity、DTO、VO 数据模型
│   └── flower-server/        # Controller、Service、Mapper、定时任务、WebSocket
├── mp-weixin/                # 用户端微信小程序
└── rider/                    # 骑手端微信小程序
```

## 技术栈

- 后端：Spring Boot 2.7.3、MyBatis、MySQL、Redis、JWT、Druid、PageHelper、Knife4j、WebSocket
- 管理端：Vue 2、TypeScript、Vue Router、Vuex、Element UI、Axios、ECharts
- 小程序端：微信小程序、uni-app 编译产物、微信登录与支付相关接口
- 文件存储：阿里云 OSS
- 数据库：MySQL

## 核心功能

- 管理端：员工登录、分类管理、商品管理、套餐管理、订单管理、工作台、营业数据统计、报表导出、店铺状态管理
- 用户端：微信登录、浏览商品和套餐、购物车、地址管理、订单提交、支付、历史订单
- 骑手端：骑手登录注册、待接任务、配送任务、历史订单、收入和个人中心
- 后端：JWT 鉴权、自动填充公共字段、统一异常处理、MyBatis 持久化、定时处理订单状态、WebSocket 消息推送

## 后端启动

1. 创建 MySQL 数据库并导入脚本：

```sql
CREATE DATABASE flower_take_out DEFAULT CHARACTER SET utf8mb4;
```

然后导入：

```text
database/flower-take-out.sql
```

2. 启动 Redis。

3. 配置开发环境变量。后端开发配置文件位于：

```text
flower-take-out/flower-take-out/flower-server/src/main/resources/application-dev.yml
```

敏感配置已改为环境变量形式，常用变量如下：

```text
FLOWER_DATASOURCE_USERNAME
FLOWER_DATASOURCE_PASSWORD
FLOWER_REDIS_PASSWORD
FLOWER_WECHAT_APPID
FLOWER_WECHAT_SECRET
FLOWER_WECHAT_RIDER_APPID
FLOWER_WECHAT_RIDER_SECRET
FLOWER_ALIOSS_ACCESS_KEY_ID
FLOWER_ALIOSS_ACCESS_KEY_SECRET
FLOWER_ALIOSS_BUCKET_NAME
```

4. 在后端 Maven 根目录启动：

```bash
cd flower-take-out/flower-take-out
mvn clean package
mvn spring-boot:run -pl flower-server
```

后端默认端口为 `8080`。

## 管理端启动

```bash
cd flower-take-out/flower-admin-vue-ts
npm install
npm run serve
```

管理端接口地址可在对应环境配置文件中调整。

## 小程序端

- 用户端目录：`flower-take-out/mp-weixin`
- 骑手端目录：`flower-take-out/rider`

使用微信开发者工具导入对应目录后运行。运行前需要保证后端服务已经启动，并根据本地环境调整接口地址、小程序 AppID 等配置。

## 说明

本项目包含完整的三端业务闭环：后台维护商品和订单，用户端完成选购下单，骑手端承接配送任务。开发环境中的密码、微信密钥、OSS 密钥等敏感信息不要直接提交到仓库，请通过环境变量或本地私有配置维护。
