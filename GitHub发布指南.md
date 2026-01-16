# GitHub 发布指南

## 步骤 1: 创建 GitHub 仓库

1. 访问 https://github.com/new
2. 填写仓库信息:
   - Repository name: `注册功能`
   - Description: `User registration system with Spring Boot and MySQL`
   - 选择 Public（公开）
   - 不要勾选 "Initialize this repository with a README"
3. 点击 "Create repository"

## 步骤 2: 添加远程仓库并推送代码

在项目目录 `d:\Window桌面\注册功能` 中打开 PowerShell 或命令提示符，执行以下命令:

```bash
git remote add origin https://github.com/你的用户名/注册功能.git
git branch -M main
git push -u origin main
```

**注意**: 将 `你的用户名` 替换为你的 GitHub 用户名。

## 步骤 3: 创建 Release

1. 访问你的 GitHub 仓库页面: https://github.com/你的用户名/注册功能
2. 点击右侧的 "Releases" 链接
3. 点击 "Create a new release" 按钮
4. 填写 Release 信息:
   - Tag version: `v1.0.0`
   - Release title: `v1.0.0 - Initial Release`
   - Description: 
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
     ```
5. 点击 "Publish release"

## 步骤 4: 上传 ZIP 文件（可选）

如果你希望用户直接下载 ZIP 文件，可以手动创建并上传:

### 创建 ZIP 文件

在项目目录中，排除以下文件和目录:
- target/
- .git/
- .idea/
- .vscode/

然后创建 ZIP 文件。

### 上传 ZIP 文件

1. 在 Release 页面，找到刚创建的 release
2. 点击 "Edit release"
3. 在 "Binary" 部分，点击 "Attach binaries by dropping them here or selecting them"
4. 选择你的 ZIP 文件
5. 点击 "Update release"

## 替代方案: 使用 GitHub 自动生成的下载链接

用户可以直接从 GitHub 下载源代码:

1. 访问你的仓库页面
2. 点击绿色的 "Code" 按钮
3. 选择 "Download ZIP"
4. 下载的 ZIP 文件包含所有源代码

## 完整的推送命令示例

假设你的 GitHub 用户名是 `username`，完整命令如下:

```bash
cd "d:\Window桌面\注册功能"
git remote add origin https://github.com/username/注册功能.git
git branch -M main
git push -u origin main
```

## 注意事项

1. 确保你已登录 GitHub
2. 确保你有创建仓库的权限
3. 如果遇到认证问题，可能需要使用 Personal Access Token
4. 推送代码前，确保所有更改已提交到本地仓库
