# Django REST Framework JWT Authentication Project

这是一个使用Django REST Framework和JWT认证的完整项目，实现了用户注册、登录和个人信息获取功能。

## 功能特性

- ✅ 用户注册端点 `/signup/`
- ✅ 用户登录端点 `/signin/`  
- ✅ 获取用户信息端点 `/me/`
- ✅ JWT令牌认证
- ✅ 邮箱正则验证
- ✅ Docker容器化部署

## 项目结构

```
project_demo/
├── config/                 # Django项目配置
│   ├── __init__.py
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
├── users/                  # 用户应用
│   ├── __init__.py
│   ├── admin.py
│   ├── apps.py
│   ├── migrations/
│   ├── models.py
│   ├── serializers.py
│   ├── urls.py
│   └── views.py
├── manage.py               # Django管理脚本
├── requirements.txt        # Python依赖
├── Dockerfile             # Docker构建配置
├── docker-compose.yml     # Docker Compose配置
└── README.md              # 项目说明
```

## 快速开始

### 使用Docker Compose启动

1. 在项目根目录运行：
   ```bash
   docker compose up
   ```

2. 服务将在 http://localhost:8000 启动

### 手动启动（开发环境）

1. 安装依赖：
   ```bash
   pip install -r requirements.txt
   ```

2. 运行数据库迁移：
   ```bash
   python manage.py migrate
   ```

3. 启动开发服务器：
   ```bash
   python manage.py runserver
   ```

## API端点

### 1. 用户注册

**端点**: `POST /signup/`

**请求示例**:
```bash
curl --location 'http://127.0.0.1:8000/signup/' \
--data-raw '{
    "email": "test@test.com",
    "password": "123"
}'
```

**响应示例**:
```json
{
    "id": 1,
    "email": "test@test.com"
}
```

### 2. 用户登录

**端点**: `POST /signin/`

**请求示例**:
```bash
curl --location 'http://127.0.0.1:8000/signin/' \
--data-raw '{
    "email": "test@test.com",
    "password": "123"
}'
```

**响应示例**:
```json
{
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### 3. 获取用户信息

**端点**: `GET /me/`

**请求示例**:
```bash
curl --location 'http://127.0.0.1:8000/me/' \
--header 'Authorization: Bearer <access_token_from_signin>'
```

**响应示例**:
```json
{
    "id": 1,
    "email": "test@test.com"
}
```

## 技术栈

- **Django 4.2.7** - Web框架
- **Django REST Framework 3.14.0** - REST API框架
- **Simple JWT 5.3.0** - JWT认证
- **PostgreSQL** - 数据库（Docker版本）
- **SQLite** - 开发数据库

## 配置说明

- 邮箱验证使用正则表达式：`^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`
- JWT访问令牌有效期：60分钟
- JWT刷新令牌有效期：1天
- 默认使用SQLite数据库，生产环境建议使用PostgreSQL

## 开发说明

项目已配置为使用自定义用户模型 `users.CustomUser`，使用邮箱作为用户名字段。

要创建超级用户：
```bash
python manage.py createsuperuser
```

访问管理后台：
http://localhost:8000/admin/

## 许可证

MIT License