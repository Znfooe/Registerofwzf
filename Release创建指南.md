# GitHub Release 创建指南

## 仓库信息

- 仓库地址: https://github.com/Znfooe/Registerofwzf
- 仓库名称: Registerofwzf
- 用户名: Znfooe

## 创建 Release 步骤

### 1. 访问仓库

打开浏览器访问: https://github.com/Znfooe/Registerofwzf

### 2. 创建 Release

1. 在仓库页面右侧，点击 **"Releases"** 链接
2. 点击 **"Create a new release"** 按钮
3. 填写以下信息：

   - **Tag version**: `v1.0.0`
   - **Release title**: `v1.0.0 - Initial Release`
   - **Description**:
     ```
     用户注册系统 v1.0.0

     功能特性:
     - 用户注册功能
     - 用户登录功能
     - 查看用户列表
     - 简洁的白色简约界面

     技术栈:
     - Spring Boot 2.7.18
     - MyBatis
     - MySQL 8.0
     - HTML + JavaScript + CSS

     快速启动:
     1. 执行 init.sql 创建数据库
     2. 配置 application.properties 中的数据库连接
     3. 运行 start.bat 启动项目
     4. 访问 http://localhost:8080

     下载方式:
     - 点击 "Code" 按钮，选择 "Download ZIP" 下载源代码
     - 或使用 Git 克隆: git clone https://github.com/Znfooe/Registerofwzf.git
     ```

4. 点击 **"Publish release"** 按钮发布

## 用户下载方式

用户可以通过以下方式下载项目：

### 方式 1: GitHub 自动生成的 ZIP

1. 访问仓库页面: https://github.com/Znfooe/Registerofwzf
2. 点击绿色的 **"Code"** 按钮
3. 选择 **"Download ZIP"**
4. 下载的 ZIP 文件包含所有源代码

### 方式 2: Git 克隆

```bash
git clone https://github.com/Znfooe/Registerofwzf.git
```

### 方式 3: Release 页面下载（推荐）

1. 访问 Releases 页面: https://github.com/Znfooe/Registerofwzf/releases
2. 选择对应的 Release 版本
3. 点击下载 ZIP 文件

## 项目文件说明

- `start.bat` - 一键启动脚本
- `init.sql` - 数据库初始化脚本
- `README.md` - 项目说明文档
- `GitHub发布指南.md` - GitHub 发布指南
- `src/` - 源代码目录
  - `main/java/com/example/` - Java 源代码
  - `main/resources/` - 配置文件和模板

## 注意事项

1. 确保已安装 MySQL 并运行
2. 确保 Maven 已正确安装
3. 修改 `application.properties` 中的数据库连接配置
4. 执行 `init.sql` 创建数据库和表
5. 运行 `start.bat` 启动项目

## 技术支持

如有问题，请查看 README.md 文件中的详细说明。
