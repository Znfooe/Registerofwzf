# 登录/注册系统

这是一个基于 Spring Boot + MyBatis + MySQL 的简单登录/注册系统。

## 技术栈

- 后端: Spring Boot 2.7.18
- 数据库: MySQL 8.0
- ORM框架: MyBatis
- 前端: HTML + JavaScript + CSS
- 构建工具: Maven

## 项目结构

```
login-register/
├── src/
│   ├── main/
│   │   ├── java/com/example/
│   │   │   ├── LoginRegisterApplication.java    # 启动类
│   │   │   ├── controller/
│   │   │   │   └── UserController.java          # 控制器
│   │   │   ├── service/
│   │   │   │   └── UserService.java             # 业务逻辑
│   │   │   ├── mapper/
│   │   │   │   └── UserMapper.java              # MyBatis Mapper接口
│   │   │   └── entity/
│   │   │       └── User.java                    # 实体类
│   │   └── resources/
│   │       ├── application.properties           # 配置文件
│   │       ├── mapper/
│   │       │   └── UserMapper.xml               # MyBatis SQL映射
│   │       └── templates/
│   │           └── register.html                # 前端页面
├── pom.xml                                       # Maven配置
└── init.sql                                      # 数据库初始化脚本
```

## 安装步骤

### 快速启动（推荐）

1. **准备环境**:
   - 确保 MySQL 已安装并运行
   - 确保 Maven 已安装（默认路径: F:\apache-maven-3.9.11-bin\apache-maven-3.9.11）

2. **创建数据库**:
   - 使用 Navicat 或 MySQL 命令行执行 `init.sql` 脚本
   - 或在 Navicat 中新建查询，复制 init.sql 内容并执行

3. **配置数据库连接**:
   - 编辑 `src/main/resources/application.properties`
   - 修改数据库用户名和密码（默认为 root/root）

4. **一键启动**:
   - 双击运行 `start.bat` 脚本
   - 脚本会自动检查并关闭占用8080端口的进程，然后启动项目

### 手动安装

#### 1. 准备环境

确保已安装:
- JDK 1.8 或更高版本
- MySQL 8.0
- Maven 3.9.11 (路径: F:\apache-maven-3.9.11-bin\apache-maven-3.9.11)

#### 2. 创建数据库

使用 Navicat 或 MySQL 命令行执行 `init.sql` 脚本:

```bash
mysql -u root -p < init.sql
```

或在 Navicat 中:
1. 连接到 MySQL
2. 新建查询
3. 复制 init.sql 内容并执行

#### 3. 配置数据库连接

编辑 `src/main/resources/application.properties`，修改数据库用户名和密码:

```properties
spring.datasource.username=root
spring.datasource.password=your_password
```

#### 4. 编译项目

```bash
cd "d:\Window桌面\注册功能"
mvn clean package
```

#### 5. 运行项目

```bash
mvn spring-boot:run
```

或者直接运行打包后的jar文件:

```bash
java -jar target/login-register-1.0.0.jar
```

## 使用说明

1. 启动项目后，在浏览器中访问: `http://localhost:8080`

2. 界面包含三个标签页:
   - **登录**: 输入用户名和密码进行登录
   - **注册**: 填写用户信息进行注册
   - **查看用户**: 查看所有已注册的用户信息

3. 注册成功后，用户信息会显示在"查看用户"标签页中

## API接口

### 注册接口
- URL: `POST /api/register`
- 请求体:
```json
{
  "username": "用户名",
  "password": "密码",
  "email": "邮箱(可选)",
  "phone": "手机号(可选)"
}
```

### 登录接口
- URL: `POST /api/login`
- 请求体:
```json
{
  "username": "用户名",
  "password": "密码"
}
```

### 查看用户接口
- URL: `GET /api/users`
- 返回所有注册用户列表

## 注意事项

1. 确保MySQL服务已启动
2. 确保数据库用户名和密码配置正确
3. 本系统为演示项目，密码未加密，生产环境请使用加密存储
4. 系统完全本地运行，无需联网

## 端口配置

默认端口为 8080，如需修改，请编辑 `application.properties`:

```properties
server.port=8081
```
