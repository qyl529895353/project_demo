FROM python:3.11-slim-bookworm

# 彻底清除所有现有源列表，只保留国内镜像源
RUN rm -rf /etc/apt/sources.list /etc/apt/sources.list.d/* && \
    echo "deb http://mirrors.aliyun.com/debian bookworm main contrib non-free non-free-firmware" > /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/debian bookworm-updates main contrib non-free non-free-firmware" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.aliyun.com/debian-security bookworm-security main contrib non-free non-free-firmware" >> /etc/apt/sources.list

# 修改 python 源
RUN echo "[global]\n\
index-url = https://pypi.tuna.tsinghua.edu.cn/simple\n\
\n\
[install]\n\
trusted-host=mirrors.aliyun.com\n\
           mirrors.aliyuncs.com\n\
           pypi.tuna.tsinghua.edu.cn\n\
           pypi.doubanio.com\n\
           pypi.python.org" > /etc/pip.conf

# 设置工作目录
WORKDIR /app

# 设置环境变量
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1


# 安装系统依赖（包含PostgreSQL所需的开发库）
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 安装Python依赖
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 复制项目文件
COPY . .

# 创建静态文件目录
RUN mkdir -p static
EXPOSE 8000
# 运行迁移和启动Gunicorn服务器
CMD python manage.py migrate && gunicorn config.wsgi:application --bind 0.0.0.0:8000
