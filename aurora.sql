-- MySQL dump 10.13  Distrib 8.0.27, for Linux (x86_64)
--
-- Host: localhost    Database: aurora
-- ------------------------------------------------------
-- Server version	8.0.27

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `t_about`
--

DROP TABLE IF EXISTS `t_about`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_about` (
  `id` int NOT NULL AUTO_INCREMENT,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '内容',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_about`
--

LOCK TABLES `t_about` WRITE;
/*!40000 ALTER TABLE `t_about` DISABLE KEYS */;
INSERT INTO `t_about` VALUES (1,'{\"content\": \"\\u8ba4\\u51c6\\u4ef0\\u6069\\u5927\\u5b66\\u7537\\u795e\\u90b9\\u51ef\\u946b\\uff01\"}','2022-07-24 17:22:13','2026-06-10 14:16:47');
/*!40000 ALTER TABLE `t_about` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_article`
--

DROP TABLE IF EXISTS `t_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_article` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL COMMENT '作者',
  `category_id` int DEFAULT NULL COMMENT '文章分类',
  `article_cover` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文章缩略图',
  `article_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `article_abstract` varchar(500) DEFAULT NULL COMMENT '文章摘要，如果该字段为空，默认取文章的前500个字符作为摘要',
  `article_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  `is_top` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否置顶 0否 1是',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否推荐 0否 1是',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除  0否 1是',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态值 1公开 2私密 3草稿',
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '文章类型 1原创 2转载 3翻译',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '访问密码',
  `original_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '原文链接',
  `create_time` datetime NOT NULL COMMENT '发表时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_article`
--

LOCK TABLES `t_article` WRITE;
/*!40000 ALTER TABLE `t_article` DISABLE KEYS */;
INSERT INTO `t_article` VALUES (135,1,217,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/311268290f1ac529c7ba87f5989f7e9c.jpg','2026-06-10','','1231231',1,1,1,1,1,NULL,NULL,'2026-06-10 13:26:33','2026-06-10 13:31:44'),(136,1,218,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/edb9295e3e2d67b78c873fe0024c6246.jpg','第一篇','','测试',0,1,1,1,1,NULL,NULL,'2026-06-10 13:42:38','2026-06-10 14:00:20'),(137,1,219,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/7a1ac2723c265f86a89f82d65a4e98ba.jpg','Hello World!','个人博客搭建之旅','## 项目简介\n\nAurora 是一个基于 **FastAPI + Vue.js** 构建的现代化个人博客系统，采用前后端分离架构，支持 Docker 一键部署。项目代码完全开源，适合作为个人博客、技术文档站点或学习全栈开发的参考项目。\n\n前端样式来源GitHub：[https://github.com/anomalyco/aurora](https://github.com/anomalyco/aurora)\n\n---\n\n## 技术栈\n\n### 后端\n| 组件 | 技术选型 |\n|------|----------|\n| 框架 | FastAPI (Python 3.11) |\n| ORM | SQLAlchemy 2.0 |\n| 数据库 | MySQL 8.0 |\n| 缓存 | Redis 7 |\n| 对象存储 | 阿里云 OSS |\n| OCR | 阿里云 OCR API |\n\n### 前端\n| 组件 | 技术选型 |\n|------|----------|\n| 前台 | Vue 2 + Element UI |\n| 后台管理 | Vue 2 + Element UI |\n| 构建工具 | Vue CLI + Webpack |\n\n### 运维\n| 组件 | 技术选型 |\n|------|----------|\n| 容器化 | Docker Compose |\n| 反向代理 | Nginx |\n| 云服务器 | 阿里云 ECS (CentOS) |\n| SSL | 宝塔面板 Let\'s Encrypt |\n\n---\n\n## 核心功能\n\n- **文章管理** — Markdown 编辑、分类、标签、归档、搜索\n- **评论系统** — 访客评论 + 管理员回复，邮件通知\n- **工具箱** — 集成文字识别（OCR）\n- **相册管理** — 图片上传至阿里云 OSS，支持瀑布流展示\n- **说说/动态** — 短内容发布，类似微博时间线\n- **友链管理** — 友情链接申请与审核\n- **站点统计** — Redis 实时计数访客、文章浏览量\n- **响应式设计** — PC / 移动端自适应\n\n---\n\n## 项目结构\n\n```\naurora/\n├── aurora-fastapi/        # 后端 FastAPI 项目\n│   └── app/\n│       ├── api/           # API 路由\n│       ├── models/        # SQLAlchemy 模型\n│       ├── schemas/       # Pydantic 校验\n│       ├── services/      # 业务逻辑\n│       ├── config/        # 配置\n│       └── core/          # 公共组件\n├── aurora-vue/            # 前端 Vue 项目\n│   ├── aurora-blog/       # 博客前台\n│   └── aurora-admin/      # 管理后台\n├── docker-compose.yml     # Docker 编排\n├── .env                   # 环境配置\n└── aurora.sql             # 数据库初始化脚本\n```\n\n---\n\n## 快速开始\n\n```bash\ngit clone https://github.com/anomalyco/aurora.git\ncd aurora\n\n# 编辑 .env 配置数据库、OSS 等\n\ndocker compose up -d\n```\n\n访问 `http://your-domain` 即可看到博客首页，`/admin` 进入管理后台。\n',0,1,0,1,1,NULL,NULL,'2026-06-10 14:00:09','2026-06-10 14:15:46'),(138,1,219,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/edb9295e3e2d67b78c873fe0024c6246.jpg','部署踩坑过程','项目部署过程中的踩坑经历分享','## 前言\n\n将 Aurora 部署到阿里云 ECS 的过程中遇到了不少坑，从数据库迁移到容器网络、从 Nginx 到 HTTPS，记录下解决方案，希望能帮到遇到类似问题的人。\n\n---\n\n## 1.  Docker 镜像拉取慢\n\n### 问题\n`docker compose up -d` 时，MySQL/Redis 镜像下载速度只有几十 KB/s，经常超时。\n\n### 解决\n配置 Docker 国内镜像加速器：\n\n```bash\n# /etc/docker/daemon.json\n{\n  \"registry-mirrors\": [\n    \"https://docker.ustc.edu.cn\",\n    \"https://hub-mirror.c.163.com\"\n  ]\n}\n\nsystemctl daemon-reload\nsystemctl restart docker\n```\n\n如果 USTC 镜像也不稳定，手动 `docker pull` 指定平台版本后再 `docker compose up`。\n\n---\n\n## 2.  container_name 冲突\n\n### 问题\n之前手动创建过 `aurora-mysql`、`aurora-redis` 容器，`docker compose up` 时报错 `Conflict. The container name \"/aurora-mysql\" is already in use`。\n\n### 解决\n```bash\ndocker rm aurora-mysql aurora-redis   # 清理旧容器\ndocker compose up -d                   # 重新创建\n```\n\n生产环境注意提前备份数据卷。\n\n---\n\n## 3. 容器间无法通过 hostname 通信\n\n### 问题\nbackend 容器里 `ping mysql` 不通，报 `Name or service not known`。原因是服务没有加入同一个 Docker 网络。\n\n### 解决\n在 `docker-compose.yml` 中显式定义网络，并为每个服务指定：\n\n```yaml\nnetworks:\n  aurora-net:\n    driver: bridge\n\nservices:\n  mysql:\n    networks:\n      - aurora-net\n  backend:\n    networks:\n      - aurora-net\n```\n\n之后 backend 通过 hostname `mysql` 和 `redis` 即可访问数据库和缓存。\n\n---\n\n## 4. MySQL 启动慢导致 backend 启动失败\n\n### 问题\nbackend 容器启动比 MySQL 快，连接数据库时报 `Can\'t connect to MySQL server`，然后进程退出，Docker 不断重启。\n\n### 解决\n三种方案组合使用：\n\n1. **healthcheck** — 等待 MySQL 真正就绪：\n```yaml\nhealthcheck:\n  test: [\"CMD\", \"mysqladmin\", \"ping\", \"-h\", \"localhost\"]\n  interval: 5s\n  timeout: 3s\n  retries: 10\n```\n\n2. **depends_on condition** — 串行依赖：\n```yaml\ndepends_on:\n  mysql:\n    condition: service_healthy\n  redis:\n    condition: service_started\n```\n\n3. **restart: always** — 即使失败也自动重试。\n\n---\n\n## 5. 前端 dist 部署与 Nginx 路由\n\n### 问题\n前端 build 后部署到 Nginx，刷新页面或直接访问 `/article/xxx` 时返回 404。Vue Router 的 history 模式需要 Nginx 配合。\n\n### 解决\n在 Nginx 配置中添加 fallback：\n\n```nginx\nlocation / {\n  try_files $uri $uri/ /index.html;\n}\n\nlocation ^~ /admin/ {\n  alias /path/to/admin/dist;\n  try_files $uri $uri/ /admin/index.html;\n}\n```\n\n注意 **`^~` 修饰符**防止被后方的正则 `location ~ .*\\.(js|css)` 覆盖 —— 这是 Nginx location 优先级的大坑。\n\n---\n\n## 6. 宝塔 Nginx + Docker 后端 + HTTPS 混合架构\n\n### 问题\n最初尝试 Docker Nginx 统一管理，但宝塔面板的 SSL 证书自动续签更方便。最终采用混合方案：宝塔 Nginx 负责 HTTPS 和前端静态文件，反向代理 `/api/` 到 Docker 内的 backend。\n\n### 最终 Nginx 配置要点\n```nginx\nserver {\n  listen 443 ssl;\n  server_name lonelydesk.cn;\n\n  # 博客前台\n  root /www/wwwroot/blog/dist;\n  index index.html;\n\n  location /api/ {\n    proxy_pass http://127.0.0.1:8080/;\n    proxy_set_header Host $host;\n    proxy_set_header X-Real-IP $remote_addr;\n  }\n\n  location ^~ /admin/ {\n    alias /www/wwwroot/admin/dist;\n    try_files $uri $uri/ /admin/index.html;\n  }\n}\n```\n\n---\n\n## 7. 后端文件修改后 Docker 不生效\n\n### 问题\n在宿主机修改了 `aurora_info.py`，重启容器后变更没生效。**调试了一小时才发现**容器运行的是构建时的镜像代码，宿主机的修改不会自动同步。\n\n### 解决\n- 小改：`docker cp host_file container:/app/path` 再 `docker restart backend`\n- 大改：`docker compose up -d --build backend`\n\n也可在开发阶段挂载源码目录进容器（但不适合生产）。\n\n---\n\n## 8.  Redis 访问计数不显示\n\n### 问题\n首页 `viewCount` 始终为 0，虽然 Redis 里有 `blog_views_count` 键且值不为空。\n\n### 原因\n`AuroraInfoService` 的构造方法没有接收到 `redis_svc` 参数，`self.redis = None`，查询时返回 0。\n\n### 解决\n在依赖注入处补传参数：\n\n```python\n# aurora_info.py\n@router.get(\"/\")\ndef get_home_info():\n    service = AuroraInfoService(db=get_db(), redis_svc=get_redis_sync())\n    return service.get_aurora_home_info()\n```\n\n---\n\n## 9. MySQL 自动递增 ID 跳跃\n\n### 问题\n`t_operation_log` 表的 id 跳到了 1600+，发现是代码中一条 INSERT 语句在 NOT NULL 列上没传值，MySQL 拒绝写入，但 `AUTO_INCREMENT` 仍然递增。\n\n### 解决\n修正 ORM 模型和 SQL，确保所有 NOT NULL 列都有默认值或在插入时显式赋值。已存在的跳跃 ID 无需处理，不影响功能。\n\n---\n\n## 10. QQ 邮箱 SMTP 连接被断开\n\n### 问题\n发送邮件验证码时报 `SMTPServerDisconnected: Connection unexpectedly closed`。\n\n### 原因\n`docker-compose.yml` 没有传递 `MAIL_*` 环境变量，容器内 `settings.MAIL_USERNAME` 为空字符串，QQ 服务器拒绝空账号登录。\n\n### 解决\n在 `.env` 中添加邮箱配置，并在 `docker-compose.yml` 中引用：\n\n```yaml\nenvironment:\n  - MAIL_HOST=${MAIL_HOST}\n  - MAIL_PORT=${MAIL_PORT}\n  - MAIL_USERNAME=${MAIL_USERNAME}\n  - MAIL_PASSWORD=${MAIL_PASSWORD}\n```\n\n---\n\n## 总结\n\n| 坑类别 | 数量 | 最浪费时间的一个 |\n|--------|------|------------------|\n| Docker 网络/容器 | 4 | 容器间 hostname 不通 |\n| Nginx 路由 | 2 | `^~` vs 正则优先级 |\n| 后端代码/配置 | 4 | Redis 没注入到 service |\n| 数据库 | 2 | 自动递增跳跃 |\n\n希望这份记录能帮你少走弯路。如有问题欢迎在 GitHub 提 Issue！\n',0,1,0,1,1,NULL,NULL,'2026-06-10 14:01:20','2026-06-10 14:01:20'),(139,1,219,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/dbd53d6bb092a510e79cb9949b7fb02c.png','Flexbox 核心口诀','','## Flexbox 核心口诀\n\nFlexbox 是一维布局，适合导航栏、列表、居中。\n\n### 容器属性\n\n```css\n.container {\n  display: flex;\n  justify-content: center;    /* 主轴：居中 */\n  align-items: center;        /* 交叉轴：居中 */\n  flex-wrap: wrap;            /* 换行 */\n  gap: 16px;                  /* 间距（不用 margin） */\n}\n```\n\n### 子项属性\n\n```css\n.item {\n  flex: 1;                    /* 等分剩余空间 */\n  align-self: flex-end;       /* 单独对齐 */\n  order: -1;                  /* 调整顺序 */\n}\n```\n\n---\n\n## CSS Grid 核心口诀\n\nGrid 是二维布局，适合页面整体框架、卡片网格。\n\n```css\n.grid {\n  display: grid;\n  grid-template-columns: repeat(3, 1fr);  /* 3 等分 */\n  grid-template-rows: auto 1fr auto;       /* 头 + 内容 + 底 */\n  gap: 20px;\n}\n\n.header {\n  grid-column: 1 / -1;        /* 跨所有列 */\n}\n\n.sidebar {\n  grid-row: 2 / 3;\n}\n```\n\n---\n\n## 实战：完美居中\n\n```css\n/* 方法 1: Flexbox */\n.parent {\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  min-height: 100vh;\n}\n\n/* 方法 2: Grid */\n.parent {\n  display: grid;\n  place-items: center;\n  min-height: 100vh;\n}\n```\n\n`place-items: center` 是 `align-items: center` + `justify-items: center` 的缩写，一行搞定居中。\n\n---\n\n## 实战：圣杯布局\n\n```css\nbody {\n  display: grid;\n  grid-template: auto 1fr auto / 200px 1fr 200px;\n  grid-template-areas:\n    \"header header header\"\n    \"nav    main   aside\"\n    \"footer footer footer\";\n  min-height: 100vh;\n}\n```\n\n---\n\n## 避坑\n\n| 问题                   | 解决方案                         |\n| ---------------------- | -------------------------------- |\n| `gap` 在旧浏览器不兼容 | 使用 `margin` + `& > * + *` 替代 |\n| `flex: 1` 内容溢出     | 加 `min-width: 0`                |\n| Grid 子项高度超出      | 加 `min-height: 0`               |\n| 图片撑大 flex 容器     | `img { max-width: 100% }`        |\n\n---\n\nFlexbox 管一维，Grid 管二维。两者配合几乎能搞定所有现代布局需求。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:01:55','2026-06-10 14:01:55'),(140,1,219,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/5b72ec1f5c8bc8280c85aaf6717525ab.jpg','为什么用 Docker Compose','','## 为什么用 Docker Compose\n\n开发一个 Web 项目通常需要 MySQL、Redis、后端、前端等多个服务。手动启动每个服务不仅麻烦，而且环境不一致容易导致\"在我电脑上能跑\"的尴尬。\n\nDocker Compose 通过一个 `docker-compose.yml` 文件定义所有服务，一条命令即可启动整个项目。\n\n---\n\n## 核心概念\n\n### service\n\n每个 service 对应一个容器，可以指定镜像、端口、环境变量、依赖关系等。\n\n### network\n\n容器默认互相隔离。Compose 会自动创建一个网络，所有 service 可以通过 service 名称互相访问。\n\n### volume\n\n容器重启后数据会丢失，volume 用来持久化数据（数据库、上传文件等）。\n\n---\n\n## 一个典型配置\n\n```yaml\nservices:\n  mysql:\n    image: mysql:8.0\n    volumes:\n      - mysql_data:/var/lib/mysql\n    healthcheck:\n      test: [\"CMD\", \"mysqladmin\", \"ping\", \"-h\", \"localhost\"]\n\n  redis:\n    image: redis:7-alpine\n    volumes:\n      - redis_data:/data\n\n  backend:\n    build: ./backend\n    ports:\n      - \"8080:8080\"\n    environment:\n      - MYSQL_HOST=mysql\n      - REDIS_HOST=redis\n    depends_on:\n      mysql:\n        condition: service_healthy\n      redis:\n        condition: service_started\n\nvolumes:\n  mysql_data:\n  redis_data:\n```\n\n---\n\n## 常用命令\n\n| 命令                                   | 说明                   |\n| -------------------------------------- | ---------------------- |\n| `docker compose up -d`                 | 后台启动所有服务       |\n| `docker compose down`                  | 停止并删除所有容器     |\n| `docker compose logs -f`               | 实时查看日志           |\n| `docker compose exec backend bash`     | 进入容器内部           |\n| `docker compose up -d --build backend` | 重新构建并启动某个服务 |\n| `docker compose restart backend`       | 重启某个服务           |\n\n---\n\n## 避坑指南\n\n1. **healthcheck + depends_on condition** — 避免后端在数据库就绪前启动导致崩溃循环\n2. **环境变量** — 敏感信息（密码、密钥）通过 `.env` 文件注入，不要硬编码\n3. **数据卷** — MySQL、Redis 务必挂载 volume，否则容器删除后数据消失\n4. **网络** — 自定义网络避免端口冲突，也方便容器间通过 hostname 通信\n\n---\n\nCompose 让多服务部署从手忙脚乱变成一行命令，是后端开发的必备技能。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:02:39','2026-06-10 14:02:39'),(141,1,219,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/2d588d1a44ac946be3fafd31ab5d839f.jpg','Python 类型注解入门 — 从动态到静态的优雅过渡','','## 为什么需要类型注解\n\nPython 是动态类型语言，灵活但易出错：\n\n```python\ndef add(a, b):\n    return a + b\n\nadd(\"1\", 2)  # TypeError 报在运行时\n```\n\n类型注解让 IDE 和类型检查器在**写代码时**就发现问题，同时还能获得更好的代码补全和文档。\n\n---\n\n## 基础语法\n\n```python\nname: str = \"Aurora\"\nage: int = 2\nis_active: bool = True\n\ndef greet(name: str) -> str:\n    return f\"Hello, {name}\"\n```\n\n---\n\n## 常用容器类型\n\n需要从 `typing` 导入：\n\n```python\nfrom typing import List, Dict, Optional, Union\n\ndef process(items: List[int]) -> Dict[str, int]:\n    return {str(i): i for i in items}\n\ndef find_user(id: int) -> Optional[dict]:\n    # 可能返回 None\n    return user_db.get(id)\n\ndef parse(value: Union[int, str]) -> int:\n    return int(value)\n```\n\nPython 3.10+ 可以用更简洁的写法：\n\n```python\ndef process(items: list[int]) -> dict[str, int]: ...\ndef parse(value: int | str) -> int: ...\n```\n\n---\n\n## Pydantic 模型\n\nFastAPI 结合 Pydantic 实现了运行时校验，是类型注解的进阶用法：\n\n```python\nfrom pydantic import BaseModel, EmailStr\n\nclass UserCreate(BaseModel):\n    username: str\n    email: EmailStr\n    age: int = 18       # 默认值\n\n# 自动校验\nuser = UserCreate(username=\"admin\", email=\"bad\")  # ValidationError\n```\n\n---\n\n## 实战技巧\n\n### 1. 用 `Optional` 表示可为空\n\n```python\ndef get_config(key: str) -> Optional[str]:\n    return configs.get(key)\n```\n\n### 2. 用 `TypeVar` 做泛型\n\n```python\nfrom typing import TypeVar\n\nT = TypeVar(\"T\")\n\ndef first(items: list[T]) -> T:\n    return items[0]\n```\n\n### 3. 使用 `Protocol` 实现鸭子类型\n\n```python\nfrom typing import Protocol\n\nclass Drawable(Protocol):\n    def draw(self) -> None: ...\n\ndef render(obj: Drawable) -> None:\n    obj.draw()\n```\n\n---\n\n类型注解不会降低运行速度，但能极大提升代码质量和开发体验。如果你的项目还没用，今天就可以开始。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:03:29','2026-06-10 14:03:29'),(142,1,221,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/5c40a289e998af3c950b1a0d369000ac.jpg','期末大作业','# 《云计算技术及应用》期末大作业\r \r ## 一、任务名称\r \r 基于阿里云 ECS、OSS、API 与 Docker 的云端 Web 应用部署实践。\r \r ## 二、任务说明\r \r 本学期《云计算技术及应用》课程已经完成了阿里云 ECS 云服务器、阿里云 OSS 对象存储、阿里云 API 调用、Docker 容器部署、Web 项目部署等相关实验。\r \r 为了检验同学们对云计算知识的综合掌握情况，现要求同学们完成一个云端 Web 应用系统的设计、部署与展示。\r \r 请同学们综合运用本学期所学的 ECS 云服务器、OSS 对象存储、 API 调用、Docker 容器部署、Web 项目部署等知识，独立形式完成一个云端 Web 应用系统的部署与展示。\r \r 项目可以选择 RuoYi 后台管理系统、个人博客系统、学生信息管理系统、在线图片管理系统、校园二手物品平台，或者其他自选 Web 项目。\r \r \r \r 本次期末大作业重点考查同学们对云计算技术的综合应用能力。项目不要求功能特别复杂，但必须体现云端部署过程和云服务使用过程。\r \r 请同学们重点关注以下内容：\r \r ```\r 项目是否能访问','# 《云计算技术及应用》期末大作业\r\n\r\n## 一、任务名称\r\n\r\n基于阿里云 ECS、OSS、API 与 Docker 的云端 Web 应用部署实践。\r\n\r\n## 二、任务说明\r\n\r\n本学期《云计算技术及应用》课程已经完成了阿里云 ECS 云服务器、阿里云 OSS 对象存储、阿里云 API 调用、Docker 容器部署、Web 项目部署等相关实验。\r\n\r\n为了检验同学们对云计算知识的综合掌握情况，现要求同学们完成一个云端 Web 应用系统的设计、部署与展示。\r\n\r\n请同学们综合运用本学期所学的 ECS 云服务器、OSS 对象存储、 API 调用、Docker 容器部署、Web 项目部署等知识，独立形式完成一个云端 Web 应用系统的部署与展示。\r\n\r\n项目可以选择 RuoYi 后台管理系统、个人博客系统、学生信息管理系统、在线图片管理系统、校园二手物品平台，或者其他自选 Web 项目。\r\n\r\n\r\n\r\n本次期末大作业重点考查同学们对云计算技术的综合应用能力。项目不要求功能特别复杂，但必须体现云端部署过程和云服务使用过程。\r\n\r\n请同学们重点关注以下内容：\r\n\r\n```\r\n项目是否能访问\r\nOSS 是否真正使用\r\nAPI / SDK 是否真正调用\r\nDocker 是否真正参与项目部署\r\n报告是否完整清晰\r\n演示是否能够说明项目运行过程\r\n```\r\n\r\n## 三、任务目标\r\n\r\n同学们需要自行选择或开发一个 Web 项目，并将该项目部署到阿里云 ECS 云服务器上（或华为云、腾讯云、百度云等，对云服务器不做限制，下面项目中均以阿里云为例），同时综合使用本学期所学的 ECS、OSS、阿里云 API、Docker 等技术，完成一个可以通过公网访问、具有实际功能的云端应用系统\r\n\r\n项目应体现以下能力：\r\n\r\n1. 项目必须部署到阿里云 ECS 服务器上，并能够通过公网 IP 或域名访问；\r\n2. 项目应具备基本 Web 功能，不能只提交简单静态页面；\r\n3. 项目中必须使用阿里云 OSS 对象存储，例如图片上传、文件存储、静态资源存储等；\r\n4. 项目中必须调用至少一种阿里云 API 或 SDK；\r\n5. 项目中必须使用 Docker 部署至少一个服务，例如 Web 服务、MySQL、Redis 或 Nginx；\r\n6. 如项目需要数据库，应完成数据库部署、连接和基本数据操作；\r\n7. 需要提交完整实验报告、项目源码、运行截图和演示视频。\r\n\r\n\r\n\r\n## 四、推荐项目方向及要求\r\n\r\n可以从以下项目方向中选择一个，也可以自拟题目，但自拟题目需要满足本任务书的基本要求\r\n\r\n1. RuoYi 云端后台管理系统；\r\n2. Flask 在线图片上传系统；\r\n3. 个人博客系统；\r\n4. 学生信息管理系统；\r\n5. 校园二手物品展示平台；\r\n6. 自选 Web 项目。\r\n\r\n\r\n\r\n### 1. RuoYi 云端后台管理系统\r\n\r\n将 RuoYi 或 RuoYi-Vue 前后端分离项目部署到阿里云 ECS 上，实现后台管理系统的访问、登录、用户管理、文件上传等功能\r\n\r\n#### 功能示例：\r\n\r\n1. 用户登录；\r\n2. 菜单管理；\r\n3. 用户管理；\r\n4. 角色管理；\r\n5. 文件上传到 OSS；\r\n6. 调用API接口实现任意功能\r\n7. 使用 Docker 部署 MySQL 或 Redis；\r\n8. 使用 Nginx 部署前端；\r\n9. 后端服务在 ECS 上正常运行。\r\n\r\n推荐技术组合：\r\n\r\n```\r\nECS + RuoYi-Vue + MySQL + Redis + Nginx + OSS + Docker\r\n```\r\n\r\n------\r\n\r\n### 2. 在线图片管理系统\r\n\r\n实现一个图片上传、图片展示、图片删除的 Web 系统，图片文件上传到阿里云 OSS 中保存\r\n\r\n#### 功能示例：\r\n\r\n1. 图片上传；\r\n2. 图片保存到 OSS；\r\n3. 图片列表展示；\r\n4. 图片删除；\r\n5. 调用API对上传的图片进行识别\r\n6. 使用 Docker 部署Flask / Spring Boot / Django 项目；\r\n7. ECS 上公网访问系统。\r\n\r\n推荐技术组合：\r\n\r\n```\r\nECS + Flask / Spring Boot / Django + OSS + Docker + MySQL\r\n```\r\n\r\n------\r\n\r\n### 3. 个人博客系统\r\n\r\n部署一个博客系统，支持文章发布、文章展示、图片上传、文章管理等功能\r\n\r\n#### 功能示例：\r\n\r\n1. 首页文章列表；\r\n2. 文章详情页；\r\n3. 后台发布文章；\r\n4. 文章图片上传到 OSS；\r\n5. 调用API接口实现任意功能\r\n6. Docker 部署数据库或 Web 服务；\r\n7. Nginx 代理访问。\r\n\r\n推荐技术组合：\r\n\r\n```\r\nECS + Web 框架 + MySQL + OSS + Docker + Nginx\r\n```\r\n\r\n------\r\n\r\n### 4. 学生信息管理系统\r\n\r\n实现学生信息的新增、查询、修改、删除功能，并支持学生头像或附件上传到 OSS\r\n\r\n#### 功能示例：\r\n\r\n学生信息新增；\r\n\r\n学生信息查询；\r\n\r\n学生信息修改；\r\n\r\n学生信息删除；\r\n\r\n学生头像上传到 OSS；\r\n\r\nDocker 部署 MySQL；\r\n\r\nECS 公网访问。\r\n\r\n推荐技术组合：\r\n\r\n```\r\nECS + Spring Boot / Flask / Django + MySQL + OSS + Docker\r\n```\r\n\r\n------\r\n\r\n### 5. 校园二手物品展示平台\r\n\r\n实现物品发布、图片上传、物品列表展示、物品详情查看等功能\r\n\r\n#### 功能示例：\r\n\r\n商品信息发布；\r\n\r\n商品图片上传 OSS；\r\n\r\n商品列表展示；\r\n\r\n商品详情展示；\r\n\r\n后台管理商品；\r\n\r\nDocker 部署项目或数据库。\r\n\r\n推荐技术组合：\r\n\r\n```\r\nECS + Web 项目 + MySQL + OSS + Docker\r\n```\r\n\r\n------\r\n\r\n### 6. 其他自选 Web 项目\r\n\r\n可以选择图书管理系统、在线留言板、商品展示网站、校园服务平台、新闻发布系统等自选项目\r\n\r\n自选项目必须满足以下条件：\r\n\r\n```\r\n能够公网访问\r\n具有基本业务功能\r\n使用 OSS\r\n调用 API 或 SDK\r\n使用 Docker\r\n有完整实验报告\r\n```\r\n\r\n\r\n\r\n## 五、基本任务要求\r\n\r\n本次大作业必须完成以下内容。\r\n\r\n------\r\n\r\n### 任务一：ECS 云服务器部署\r\n\r\n#### 1. 基本要求\r\n\r\n需要在阿里云 ECS 云服务器上完成项目部署,具体可以参考学习通实验二过程\r\n\r\n要求包括：\r\n\r\n1. 创建或使用已有阿里云 ECS 实例；\r\n2. 配置安全组规则；\r\n3. 使用 SSH 工具远程连接服务器；\r\n4. 在 ECS 上安装项目运行环境；\r\n5. 将 Web 项目部署到 ECS；\r\n6. 项目能够通过公网 IP 或域名访问。\r\n\r\n访问形式可以是：\r\n\r\n```\r\nhttp://公网IP:端口号\r\n```\r\n\r\n例如：\r\n\r\n```\r\nhttp://xxx.xxx.xxx.xxx:8080\r\n```\r\n\r\n也可以使用域名访问：（加分，但买域名要花钱，如果未来想放项目到简历中可以推荐）\r\n\r\n```\r\nhttp://www.xxx.com\r\n```\r\n\r\n------\r\n\r\n#### 2. 截图要求\r\n\r\n实验报告中需要包含以下截图：\r\n\r\n1. ECS 实例信息截图；\r\n2. ECS 公网 IP 截图；\r\n3. 安全组规则配置截图；\r\n4. SSH 连接服务器成功截图；\r\n5. 项目在公网访问成功截图；\r\n\r\n------\r\n\r\n### 任务二：Web 应用部署\r\n\r\n#### 1. 基本要求\r\n\r\n部署的项目必须是一个具有实际功能的 Web 应用，不能只提交一个简单静态 HTML 页面。\r\n\r\n对于自选Web 项目至少应包含以下功能中的两项（功能越多可以额外加分）：\r\n\r\n1. 用户登录；\r\n2. 数据新增；\r\n3. 数据查询；\r\n4. 数据修改；\r\n5. 数据删除；\r\n6. 文件上传；\r\n7. 图片展示；\r\n8. 后台管理；\r\n9. API 调用结果展示；\r\n10. 数据统计或列表展示。\r\n\r\n------\r\n\r\n#### 2. 可选技术\r\n\r\n学生可以选择以下任意技术路线：\r\n\r\n| 类型         | 可选技术                      |\r\n| ------------ | ----------------------------- |\r\n| Java 项目    | Spring Boot、SSM、RuoYi       |\r\n| Python 项目  | Flask、Django                 |\r\n| 前端项目     | Vue、React、HTML + CSS + JS   |\r\n| Node.js 项目 | Express、NestJS               |\r\n| 数据库       | MySQL、SQLite、Redis、MongoDB |\r\n| Web 服务器   | Nginx、Tomcat                 |\r\n| 容器工具     | Docker、Docker Compose        |\r\n\r\n------\r\n\r\n### 任务三：数据库或数据存储\r\n\r\n#### 1. 基本要求\r\n\r\n项目应使用数据库或其他数据存储方式保存业务数据。\r\n\r\n可选方式包括：\r\n\r\n1. 在 ECS 上直接安装 MySQL；\r\n2. 使用 Docker 部署 MySQL；\r\n3. 使用 SQLite；\r\n4. 使用阿里云 RDS；\r\n5. 使用 Redis 保存部分数据；\r\n6. 使用 MongoDB 等其他数据库。\r\n\r\n------\r\n\r\n#### 2. 数据功能要求\r\n\r\n项目中至少需要有一类业务数据。\r\n\r\n例如：\r\n\r\n| 项目类型         | 业务数据示例                 |\r\n| ---------------- | ---------------------------- |\r\n| 学生信息管理系统 | 学号、姓名、班级、联系方式   |\r\n| 博客系统         | 文章标题、文章内容、发布时间 |\r\n| 图片管理系统     | 图片名称、图片地址、上传时间 |\r\n| 二手物品平台     | 商品名称、价格、图片、描述   |\r\n| RuoYi 系统       | 用户、角色、菜单、日志       |\r\n\r\n项目至少应能完成以下一种数据操作：\r\n\r\n```\r\n新增数据\r\n查询数据\r\n修改数据\r\n删除数据\r\n```\r\n\r\n如果能够完成完整的增删改查，评分更高。\r\n\r\n------\r\n\r\n### 任务四：阿里云 OSS 对象存储使用\r\n\r\n#### 1. 基本要求\r\n\r\n项目必须使用阿里云 OSS 对象存储（其他云平台也有对象存储服务，例如华为云OBS，腾讯云COS等等，如果你项目使用的是其他云平台就用对应云平台的对象存储服务，当然如果你用华为云的ECS主机，但是存储用的阿里云OSS也可以，只要你会部署就行）\r\n\r\nOSS 不能只停留在创建 Bucket 的层面，必须在项目中实际使用。\r\n\r\n------\r\n\r\n#### 2. 可选实现方式\r\n\r\n可以选择以下任意一种方式完成 OSS 使用要求。\r\n\r\n##### 方式一：上传文件到 OSS\r\n\r\n例如：\r\n\r\n1. 用户上传头像；\r\n2. 用户上传图片；\r\n3. 用户上传文档；\r\n4. 商品图片上传；\r\n5. 文章封面上传。\r\n\r\n文件最终应保存到阿里云 OSS 中。\r\n\r\n------\r\n\r\n##### 方式二：静态资源存储到 OSS\r\n\r\n例如：\r\n\r\n将网站中的图片、CSS、JS、附件等资源上传到 OSS，并在网页中通过 OSS 链接访问。\r\n\r\n------\r\n\r\n##### 方式三：通过后端调用 OSS SDK\r\n\r\n例如：\r\n\r\n使用 Java、Python 或 Node.js 调用 OSS SDK，实现：\r\n\r\n1. 文件上传；\r\n2. 文件下载；\r\n3. 文件删除；\r\n4. 文件访问链接生成；\r\n5. 文件列表获取。\r\n\r\n------\r\n\r\n#### 方式四：OSS 静态网站托管\r\n\r\n将前端静态页面或资源部署到 OSS，并配置静态网站访问。\r\n\r\n------\r\n\r\n#### 3. 最低要求\r\n\r\nOSS 部分至少应满足以下要求：\r\n\r\n1. 创建 OSS Bucket；\r\n2. 上传至少 1 个文件；\r\n3. 项目页面中能够访问 OSS 中的资源；\r\n4. 报告中说明 OSS 在项目中的作用；\r\n5. 提供 OSS 文件列表截图；\r\n6. 提供项目访问 OSS 文件的截图。\r\n\r\n------\r\n\r\n### 任务五：阿里云 API 或 SDK 调用\r\n\r\n#### 1. 基本要求\r\n\r\n项目中必须调用至少一种阿里云 API 或 SDK。（ OSS SDK 除外）\r\n\r\n如果项目中使用 OSS SDK 完成文件上传、下载、删除等操作，不视为完成 API / SDK 调用要求\r\n\r\n------\r\n\r\n#### 2. 可选 API 或云服务\r\n\r\n可以选择以下任意一种：\r\n\r\n| API / SDK 类型 | 应用场景               |\r\n| -------------- | ---------------------- |\r\n| OSS SDK        | 文件上传、下载、删除   |\r\n| 短信服务 API   | 注册验证码、登录验证码 |\r\n| OCR API        | 图片文字识别           |\r\n| 图像识别 API   | 图片分类、图片审核     |\r\n| 内容安全 API   | 文本审核、图片审核     |\r\n| 机器翻译 API   | 文本翻译               |\r\n| 语音识别 API   | 语音转文字             |\r\n| 云监控 API     | 获取服务器监控信息     |\r\n| 日志服务 API   | 上传或查询日志         |\r\n| 其他 API       | 根据项目需要选择       |\r\n\r\n------\r\n\r\n#### 3. 报告要求\r\n\r\n实验报告中需要说明：\r\n\r\n1. 调用了哪一种 API 或 SDK；\r\n2. API 或 SDK 的作用是什么；\r\n3. 调用流程是什么；\r\n4. 核心代码是什么；\r\n5. 调用结果如何展示。\r\n\r\n------\r\n\r\n### 任务六：Docker 容器部署\r\n\r\n#### 1. 基本要求\r\n\r\n项目中必须使用 Docker 部署至少一个与项目运行相关的服务。\r\n\r\n允许采用：\r\n\r\n```\r\n部分服务使用 Docker，部分服务不使用 Docker\r\n```\r\n\r\n也就是说，本次大作业允许混合部署方式。\r\n\r\n------\r\n\r\n#### 2. 有效的 Docker 使用方式\r\n\r\n以下方式均可视为有效使用 Docker：\r\n\r\n1. 使用 Docker 部署 MySQL；\r\n2. 使用 Docker 部署 Redis；\r\n3. 使用 Docker 部署 Nginx；\r\n4. 使用 Docker 部署后端服务；\r\n5. 使用 Docker 部署前端服务；\r\n6. 使用 Docker Compose 编排多个服务。\r\n\r\n------\r\n\r\n#### 3. 不允许的 Docker 使用方式\r\n\r\n以下情况不能作为高质量完成：\r\n\r\n1. 只运行 `hello-world` 容器；\r\n2. 运行了 Docker 容器，但与项目无关；\r\n3. Docker 容器无法正常启动；\r\n4. Docker 容器没有在项目中发挥实际作用。\r\n\r\n例如，仅执行：\r\n\r\n```\r\ndocker run hello-world\r\n```\r\n\r\n#### 4.允许进行混合部署\r\n\r\n可以混合部署，例如：\r\n\r\n```\r\nECS 服务器\r\n├── 前端项目：直接用 Nginx 部署，不用 Docker\r\n├── 后端项目：直接用 Java / Python 启动，不用 Docker\r\n├── MySQL：使用 Docker 部署\r\n├── Redis：使用 Docker 部署\r\n└── 文件存储：使用阿里云 OSS\r\n```\r\n\r\n或者：\r\n\r\n```\r\nECS 服务器\r\n├── 前端项目：Docker 部署 Nginx\r\n├── 后端项目：Docker 部署 Spring Boot / Flask\r\n├── MySQL：直接安装在 ECS 上，不用 Docker\r\n└── OSS：用于文件上传\r\n```\r\n\r\n\r\n\r\n\r\n\r\n------\r\n\r\n### 任务七：Nginx 部署或反向代理（选）\r\n\r\n#### 1. 基本要求\r\n\r\nNginx 不作为强制要求，但建议使用。\r\n\r\n可以完成以下任务之一：\r\n\r\n1. 使用 Nginx 部署前端页面；\r\n2. 使用 Nginx 反向代理后端接口；\r\n3. 使用 Nginx 实现端口转发；\r\n4. 使用 Nginx 部署静态资源；\r\n5. 使用 Docker 运行 Nginx。\r\n\r\n------\r\n\r\n#### 2. 示例配置\r\n\r\n```\r\nserver {\r\n    listen 80;\r\n    server_name 你的公网IP或域名;\r\n\r\n    location / {\r\n        root /usr/share/nginx/html;\r\n        index index.html;\r\n    }\r\n\r\n    location /api/ {\r\n        proxy_pass http://127.0.0.1:8080/;\r\n    }\r\n}\r\n```\r\n\r\n## \r\n\r\n## 六、任务完成标准\r\n\r\n最终提交的项目必须满足以下最低标准：\r\n\r\n\r\n\r\n| 序号 | 要求                          | 是否必须   |\r\n| ---- | ----------------------------- | ---------- |\r\n| 1    | 网站部署到 ECS 并可公网访问   | 必须       |\r\n| 2    | 使用数据库或数据存储          | 强烈建议   |\r\n| 3    | 使用 OSS 存储文件或静态资源   | 必须       |\r\n| 4    | 调用至少一种阿里云 API 或 SDK | 必须       |\r\n| 5    | 使用 Docker 部署至少一个服务  | 必须       |\r\n| 6    | 提交完整实验报告              | 必须       |\r\n| 7    | 提交项目源码或核心代码        | 必须       |\r\n| 8    | 进行现场演示或录屏演示        | 必须       |\r\n| 9    | 使用 Nginx 反向代理           | 建议，加分 |\r\n\r\n### 加分项\r\n\r\n本次大作业设置加分项\r\n\r\n| 加分内容                                               |\r\n| ------------------------------------------------------ |\r\n| 使用 Docker Compose 部署多个服务                       |\r\n| 使用 Nginx 完成前后端反向代理                          |\r\n| 使用域名访问项目                                       |\r\n| 配置 HTTPS 证书                                        |\r\n| 使用阿里云 RDS、Redis、短信、OCR、内容安全等更多云服务 |\r\n| 系统界面美观、功能较丰富                               |\r\n| 部署文档规范，能够按照文档重新部署                     |\r\n\r\n\r\n\r\n## 七、提交材料要求\r\n\r\n需要提交以下材料。\r\n\r\n------\r\n\r\n### 1. 项目源码\r\n\r\n提交内容包括：\r\n\r\n```\r\n前端代码\r\n后端代码\r\n数据库脚本\r\nDockerfile\r\ndocker-compose.yml\r\nNginx 配置文件\r\n其他必要配置文件\r\n```\r\n\r\n可以提交压缩包，也可以提交 Gitee、GitHub 等仓库链接。\r\n\r\n------\r\n\r\n### 2. 实验报告\r\n\r\n实验报告建议提交 Word 或 PDF 格式。\r\n\r\n报告文件命名格式建议为：\r\n\r\n```\r\n班级_姓名_学号_云计算期末大作业报告\r\n```\r\n\r\n例如：\r\n\r\n```\r\n数据科学与大数据技术1班_张三_20210001_云计算期末大作业报告.pdf\r\n```\r\n\r\n------\r\n\r\n### 3. 演示视频\r\n\r\n建议提交 3—5 分钟演示视频。\r\n\r\n视频内容包括：\r\n\r\n1. 项目公网访问；\r\n2. 系统主要功能展示；\r\n3. OSS 文件上传或访问展示；\r\n4. API / SDK 调用结果展示；\r\n5. Docker 容器运行状态展示；\r\n6. 简要说明项目部署结构。\r\n\r\n视频命名格式建议为：\r\n\r\n```\r\n班级_姓名_学号_项目演示视频.mp4\r\n```\r\n\r\n------\r\n\r\n### 4. 项目访问地址（放附录中的第一页）\r\n\r\n提交公网访问地址，例如：\r\n\r\n```\r\nhttp://公网IP:端口号\r\n```\r\n\r\n或：\r\n\r\n```\r\nhttp://域名\r\n```\r\n\r\n如果使用了后台管理系统，需要提供测试账号和密码。\r\n\r\n例如：\r\n\r\n```\r\n账号：admin\r\n密码：123456\r\n```\r\n\r\n------\r\n\r\n### 5. 截图材料\r\n\r\n报告中至少需要包含以下截图：\r\n\r\n| 序号 | 截图内容                     |\r\n| ---- | ---------------------------- |\r\n| 1    | ECS 实例信息截图             |\r\n| 2    | ECS 安全组规则截图           |\r\n| 3    | SSH 连接服务器截图           |\r\n| 4    | 项目运行命令或服务启动截图   |\r\n| 5    | 网站公网访问成功截图         |\r\n| 6    | 数据库连接或数据表截图       |\r\n| 7    | OSS Bucket 文件列表截图      |\r\n| 8    | 项目中访问 OSS 文件截图      |\r\n| 9    | API 或 SDK 调用结果截图      |\r\n| 10   | Docker 容器运行状态截图      |\r\n| 11   | Nginx 配置或运行截图，若使用 |\r\n| 12   | 项目主要功能页面截图         |\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n## 八、实验报告参考目录\r\n\r\n实验报告建议按照以下结构撰写。\r\n\r\n```\r\n一、项目概述\r\n二、项目需求分析\r\n三、系统总体架构\r\n四、使用的云服务与技术说明\r\n五、ECS 云服务器配置过程\r\n六、Web 项目部署过程\r\n七、数据库部署与连接\r\n八、OSS 对象存储配置与使用\r\n九、阿里云 API / SDK 调用实现\r\n十、Docker 容器部署过程\r\n十一、Nginx 部署或反向代理配置\r\n十二、系统功能测试与运行效果\r\n十三、遇到的问题与解决方法\r\n十四、项目总结与心得体会\r\n十五、附录：访问地址、核心代码、配置文件\r\n```\r\n\r\n\r\n\r\n## 九、参考资源\r\n\r\n- 若依官方文档：[ruoyi.vip](http://www.ruoyi.vip)\r\n- 阿里云 SDK 文档：[help.aliyun.com](https://help.aliyun.com)\r\n- 阿里云建站：[搭建网站的完整步骤与全流程-云服务器 ECS-阿里云](https://help.aliyun.com/zh/ecs/user-guide/build-a-website/?spm=a2c4g.11186623.help-menu-25365.d_0_10_5.f3f67067GHcaLh&scm=20140722.H_151697._.OR_help-T_cn~zh-V_1)\r\n- 华为云建站：[ECS搭建网站入门_最佳实践_弹性云服务器 ECS-华为云](https://support.huaweicloud.com/bestpractice-ecs/ecs_web_0001.html)\r\n- Docker Compose 文档：[docs.docker.com](https://docs.docker.com/compose)\r\n- [Docker 容器使用 | 菜鸟教程](https://www.runoob.com/docker/docker-container-usage.html)\r\n\r\n\r\n\r\n',1,1,0,1,2,NULL,'无','2026-06-10 14:14:26','2026-06-10 14:15:43'),(143,1,222,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/9429430342c138b18f41aa11852ed097.jpg','Vue 2 开发踩坑与技巧总结','## 组件通信  ```javascript // 1. props 向下传 // 父组件 <child :data=\"list\" />  // 2. $emit 向上传 this.$emit(\'update\', value)  // 3. eventBus（跨组件） const bus = new Vue() bus.$on(\'refresh\', () => {}) bus.$emit(\'refresh\')  // 4. Vuex this.$store.state.user.token this.$store.commit(\'setToken\', token) ```  ---  ## Element UI 坑  ### el-upload 自动上传 ```html <el-upload   :auto-upload=\"false\"          <!-- 关闭自动上传 -->   :on-success=\"handleSuccess\"   :headers=\"{ Authorization: \'Bearer \' + token }\"> </el-upload> ```  ⚠️','## 组件通信\n\n```javascript\n// 1. props 向下传\n// 父组件\n<child :data=\"list\" />\n\n// 2. $emit 向上传\nthis.$emit(\'update\', value)\n\n// 3. eventBus（跨组件）\nconst bus = new Vue()\nbus.$on(\'refresh\', () => {})\nbus.$emit(\'refresh\')\n\n// 4. Vuex\nthis.$store.state.user.token\nthis.$store.commit(\'setToken\', token)\n```\n\n---\n\n## Element UI 坑\n\n### el-upload 自动上传\n```html\n<el-upload\n  :auto-upload=\"false\"          <!-- 关闭自动上传 -->\n  :on-success=\"handleSuccess\"\n  :headers=\"{ Authorization: \'Bearer \' + token }\">\n</el-upload>\n```\n\n⚠️ `headers` 必须在 `data()` 中定义，不能直接在 template 里拼接。\n\n### el-table 动态列不更新\n```html\n<el-table :key=\"tableKey\">      <!-- 加 key 强制重新渲染 -->\n```\n\n---\n\n## 路由权限\n\n```javascript\n// 路由守卫\nrouter.beforeEach((to, from, next) => {\n  const token = sessionStorage.getItem(\'token\')\n  if (to.meta.requiresAuth && !token) {\n    next(\'/login\')\n  } else {\n    next()\n  }\n})\n```\n\n---\n\n## 实用工具函数\n\n```javascript\n// 防抖\ndebounce(fn, delay) {\n  let timer\n  return function(...args) {\n    clearTimeout(timer)\n    timer = setTimeout(() => fn.apply(this, args), delay)\n  }\n}\n\n// 深拷贝\nfunction deepClone(obj) {\n  return JSON.parse(JSON.stringify(obj))\n  // 注意：会丢失函数、undefined、Symbol\n}\n```\n\n---\n\nVue 2 虽然已进入维护期，但生态成熟稳定。掌握这些技巧能少走很多弯路。',0,0,0,1,1,NULL,NULL,'2026-06-10 14:17:16','2026-06-10 14:18:38'),(144,1,223,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/311268290f1ac529c7ba87f5989f7e9c.jpg','Git 实用技巧 — 日常开发高频操作','## 基础操作  ### 修改最近一次 commit 信息 ```bash git commit --amend -m \"新的提交信息\" ```  ### 撤销工作区的修改 ```bash git checkout -- <file>        # 丢弃单个文件 git restore <file>            # 新版写法 ```  ### 暂存当前工作 ```bash git stash                # 暂存 git stash pop            # 恢复并删除 git stash list           # 查看所有暂存 ```  ---  ## 分支管理  ### 合并 vs 变基 ```bash # 合并（保留历史分叉） git merge feature  # 变基（线性历史） git checkout feature git rebase main ```  ### 删除已合并的分支 ```bash git branch -d feature          # 本地 git push origin --delete f','## 基础操作\n\n### 修改最近一次 commit 信息\n```bash\ngit commit --amend -m \"新的提交信息\"\n```\n\n### 撤销工作区的修改\n```bash\ngit checkout -- <file>        # 丢弃单个文件\ngit restore <file>            # 新版写法\n```\n\n### 暂存当前工作\n```bash\ngit stash                # 暂存\ngit stash pop            # 恢复并删除\ngit stash list           # 查看所有暂存\n```\n\n---\n\n## 分支管理\n\n### 合并 vs 变基\n```bash\n# 合并（保留历史分叉）\ngit merge feature\n\n# 变基（线性历史）\ngit checkout feature\ngit rebase main\n```\n\n### 删除已合并的分支\n```bash\ngit branch -d feature          # 本地\ngit push origin --delete feature  # 远程\n```\n\n---\n\n## 后悔药\n\n```bash\n# 回退到某个 commit，保留工作区修改\ngit reset --soft HEAD~1\n\n# 回退到某个 commit，丢弃所有修改\ngit reset --hard <commit-hash>\n\n# 后悔了想找回\ngit reflog                # 查看所有 HEAD 变动\ngit reset --hard HEAD@{1}\n```\n\n---\n\n## 实用配置\n\n```bash\n# 让 git log 更好看\ngit config --global alias.lg \"log --graph --oneline --all --decorate\"\n\n# 忽略文件权限变更\ngit config core.fileMode false\n```\n\n记住：`reflog` 是你的救命稻草，只要提交过就能找回。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:17:16','2026-06-10 14:18:55'),(145,1,224,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/dc08238dc4fbe7067a5efd512ab1383c.png','Linux 运维常用命令速查手册','## 文件操作  ```bash # 查看文件内容 tail -n 50 -f app.log          # 实时滚动查看最新50行 less app.log                   # 分页查看（支持搜索 /keyword） head -n 20 app.log             # 查看开头20行  # 查找文件 find /www -name \"*.py\"         # 按名称查找 find /www -mtime -1            # 最近一天修改过的文件  # 磁盘占用 du -sh /www/*                  # 查看每个目录大小 df -h                          # 查看磁盘剩余空间 ```  ---  ## 系统监控  ```bash # 进程 top                            # 实时进程监控（按 q 退出） ps aux | grep python           # 查找 Python 进程  # 端口 netstat -tlnp | grep','## 文件操作\n\n```bash\n# 查看文件内容\ntail -n 50 -f app.log          # 实时滚动查看最新50行\nless app.log                   # 分页查看（支持搜索 /keyword）\nhead -n 20 app.log             # 查看开头20行\n\n# 查找文件\nfind /www -name \"*.py\"         # 按名称查找\nfind /www -mtime -1            # 最近一天修改过的文件\n\n# 磁盘占用\ndu -sh /www/*                  # 查看每个目录大小\ndf -h                          # 查看磁盘剩余空间\n```\n\n---\n\n## 系统监控\n\n```bash\n# 进程\ntop                            # 实时进程监控（按 q 退出）\nps aux | grep python           # 查找 Python 进程\n\n# 端口\nnetstat -tlnp | grep 8080      # 查看端口占用\nss -tlnp | grep 80\n\n# 内存\nfree -h                        # 内存使用情况\n```\n\n---\n\n## Docker 运维\n\n```bash\ndocker ps -a                   # 查看所有容器（含停止的）\ndocker logs -f aurora-backend  # 实时查看日志\ndocker exec -it aurora-backend bash   # 进入容器\n\ndocker stats                   # 容器资源占用\ndocker system prune            # 清理无用资源\n\ndocker inspect aurora-backend  # 查看容器元信息\n```\n\n---\n\n## 网络排查\n\n```bash\ncurl -v http://localhost:8080/api/   # 测试接口\nping -c 4 baidu.com                  # 测试连通性\nnslookup smtp.qq.com                 # DNS 解析\n```\n\n---\n\n## 实用技巧\n\n- `Ctrl + R` — 搜索历史命令\n- `!!` — 执行上一条命令\n- `Alt + .` — 粘贴上一条命令的最后一个参数\n- `Ctrl + W` — 向前删除一个词\n\n把这几个记熟，日常运维效率翻倍。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:17:16','2026-06-10 14:18:06'),(146,1,225,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/articles/08cd94edce560ec82d8ec34e66beb38b.jpg','MySQL 性能优化入门 — 索引与查询优化','## 索引的本质  索引是数据库的\"目录\"——没有索引就是逐页翻书，有了索引直接跳到指定页码。  ### 适合加索引的场景 - `WHERE` 条件列 - `JOIN` 关联列 - `ORDER BY` 排序列 - 区分度高的列（如用户 ID，而不是性别）  ### 不适合加索引的场景 - 频繁更新的列（索引维护成本高） - 数据量小的表（全表扫描更快） - 区分度低的列（如 `is_delete` 只有 0/1）  ---  ## 常见索引类型  ```sql -- 普通索引 ALTER TABLE t_article ADD INDEX idx_title (article_title);  -- 联合索引（最左前缀原则） ALTER TABLE t_article ADD INDEX idx_cat_status (category_id, status);  -- 唯一索引 ALTER TABLE t_user ADD UNIQUE INDEX uk_username (username);  -- 全文索引（适合大文本搜索） ALTER TABLE t_article ADD','## 索引的本质\n\n索引是数据库的\"目录\"——没有索引就是逐页翻书，有了索引直接跳到指定页码。\n\n### 适合加索引的场景\n- `WHERE` 条件列\n- `JOIN` 关联列\n- `ORDER BY` 排序列\n- 区分度高的列（如用户 ID，而不是性别）\n\n### 不适合加索引的场景\n- 频繁更新的列（索引维护成本高）\n- 数据量小的表（全表扫描更快）\n- 区分度低的列（如 `is_delete` 只有 0/1）\n\n---\n\n## 常见索引类型\n\n```sql\n-- 普通索引\nALTER TABLE t_article ADD INDEX idx_title (article_title);\n\n-- 联合索引（最左前缀原则）\nALTER TABLE t_article ADD INDEX idx_cat_status (category_id, status);\n\n-- 唯一索引\nALTER TABLE t_user ADD UNIQUE INDEX uk_username (username);\n\n-- 全文索引（适合大文本搜索）\nALTER TABLE t_article ADD FULLTEXT INDEX ft_content (article_content);\n```\n\n---\n\n## EXPLAIN 分析执行计划\n\n```sql\nEXPLAIN SELECT * FROM t_article WHERE category_id = 1;\n```\n\n重点关注：\n| 字段 | 说明 |\n|------|------|\n| `type` | `const` > `ref` > `range` > `index` > `ALL` |\n| `key` | 实际使用的索引 |\n| `rows` | 扫描行数，越小越好 |\n| `Extra` | `Using index` 是好事，`Using filesort` 要警惕 |\n\n---\n\n## 经典优化案例\n\n### 1. 分页偏移大\n```sql\n-- 慢：偏移 100000 条需要扫描 100000 行\nSELECT * FROM t_article LIMIT 100000, 20;\n\n-- 快：通过主键定位\nSELECT * FROM t_article WHERE id > 100000 LIMIT 20;\n```\n\n### 2. 避免 SELECT *\n```sql\n-- 只取需要的列，让索引覆盖查询\nSELECT id, article_title FROM t_article WHERE category_id = 1;\n```\n\n### 3. 函数包裹列会导致索引失效\n```sql\n-- 慢 WHERE DATE(create_time) = \'2026-06-10\'\n\n-- 快 WHERE create_time >= \'2026-06-10\' AND create_time < \'2026-06-11\'\n```\n\n---\n\n## 慢查询日志\n\n```sql\n-- 开启慢查询日志\nSET GLOBAL slow_query_log = ON;\nSET GLOBAL long_query_time = 1;  -- 超过 1 秒记录\n```\n\n定期检查慢日志，找到瓶颈 SQL 针对性优化，是 MySQL 调优最直接的手段。',0,1,0,1,1,NULL,NULL,'2026-06-10 14:17:16','2026-06-10 14:17:44');
/*!40000 ALTER TABLE `t_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_article_tag`
--

DROP TABLE IF EXISTS `t_article_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_article_tag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL COMMENT '文章id',
  `tag_id` int NOT NULL COMMENT '标签id',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `fk_article_tag_1` (`article_id`) USING BTREE,
  KEY `fk_article_tag_2` (`tag_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_article_tag`
--

LOCK TABLES `t_article_tag` WRITE;
/*!40000 ALTER TABLE `t_article_tag` DISABLE KEYS */;
INSERT INTO `t_article_tag` VALUES (87,137,43),(88,137,44),(89,137,45),(90,138,43),(91,138,44),(92,138,45),(93,139,43),(94,139,44),(95,139,45),(96,140,46),(97,140,47),(98,141,48),(99,141,49),(100,141,43),(101,142,50),(115,146,59),(116,146,60),(117,146,61),(118,146,62),(119,145,56),(120,145,57),(121,145,58),(122,144,53),(123,144,54),(124,144,55),(125,143,45),(126,143,51),(127,143,52);
/*!40000 ALTER TABLE `t_article_tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_category`
--

DROP TABLE IF EXISTS `t_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=226 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_category`
--

LOCK TABLES `t_category` WRITE;
/*!40000 ALTER TABLE `t_category` DISABLE KEYS */;
INSERT INTO `t_category` VALUES (217,'123','2026-06-10 13:26:33','2026-06-10 13:26:33'),(218,'Python','2026-06-10 13:42:38','2026-06-10 13:42:38'),(219,'技术分享','2026-06-10 14:00:09','2026-06-10 14:00:09'),(220,'默认','2026-06-10 14:14:26','2026-06-10 14:14:26'),(221,'期末大作业','2026-06-10 14:15:43','2026-06-10 14:15:43'),(222,'前端','2026-06-10 14:17:16','2026-06-10 14:17:16'),(223,'编程','2026-06-10 14:17:16','2026-06-10 14:17:16'),(224,'运维','2026-06-10 14:17:16','2026-06-10 14:17:16'),(225,'数据库','2026-06-10 14:17:16','2026-06-10 14:17:16');
/*!40000 ALTER TABLE `t_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_comment`
--

DROP TABLE IF EXISTS `t_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_comment` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NOT NULL COMMENT '评论用户Id',
  `topic_id` int DEFAULT NULL COMMENT '评论主题id',
  `comment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评论内容',
  `reply_user_id` int DEFAULT NULL COMMENT '回复用户id',
  `parent_id` int DEFAULT NULL COMMENT '父评论id',
  `type` tinyint NOT NULL COMMENT '评论类型 1.文章 2.留言 3.关于我 4.友链 5.说说',
  `is_delete` tinyint NOT NULL DEFAULT '0' COMMENT '是否删除  0否 1是',
  `is_review` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否审核',
  `create_time` datetime NOT NULL COMMENT '评论时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `fk_comment_user` (`user_id`) USING BTREE,
  KEY `fk_comment_parent` (`parent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1034 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_comment`
--

LOCK TABLES `t_comment` WRITE;
/*!40000 ALTER TABLE `t_comment` DISABLE KEYS */;
INSERT INTO `t_comment` VALUES (1032,1024,NULL,'666',NULL,NULL,3,0,1,'2026-06-10 14:16:55','2026-06-10 14:16:55'),(1033,1024,NULL,'你邹少真的强👍',NULL,NULL,2,0,1,'2026-06-10 14:33:55','2026-06-10 14:33:55');
/*!40000 ALTER TABLE `t_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_exception_log`
--

DROP TABLE IF EXISTS `t_exception_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_exception_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `opt_uri` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '请求接口',
  `opt_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '请求方式',
  `request_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求方式',
  `request_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求参数',
  `opt_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '操作描述',
  `exception_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '异常信息',
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'ip',
  `ip_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'ip来源',
  `create_time` datetime NOT NULL COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_exception_log`
--

LOCK TABLES `t_exception_log` WRITE;
/*!40000 ALTER TABLE `t_exception_log` DISABLE KEYS */;
INSERT INTO `t_exception_log` VALUES (1,'/api/users/code','GET /api/users/code','GET','{\'username\': \'50891060\'}','Connection unexpectedly closed','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 88, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/auth.py\", line 73, in send_code\n    service.send_code(username)\n  File \"/app/app/services/user_service.py\", line 50, in send_code\n    self.mail.send(username, \"验证码\", f\"您的验证码是：{code}，15分钟内有效。\")\n  File \"/app/app/services/mail_service.py\", line 22, in send\n    server.login(self.username, self.password)\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 739, in login\n    (code, resp) = self.auth(\n                   ^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 642, in auth\n    (code, resp) = self.docmd(\"AUTH\", mechanism + \" \" + response)\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 432, in docmd\n    return self.getreply()\n           ^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 405, in getreply\n    raise SMTPServerDisconnected(\"Connection unexpectedly closed\")\nsmtplib.SMTPServerDisconnected: Connection unexpectedly closed\n','175.43.169.126',NULL,'2026-06-10 13:34:38'),(2,'/api/users/code','GET /api/users/code','GET','{\'username\': \'50891060\'}','Connection unexpectedly closed','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 88, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/auth.py\", line 73, in send_code\n    service.send_code(username)\n  File \"/app/app/services/user_service.py\", line 50, in send_code\n    self.mail.send(username, \"验证码\", f\"您的验证码是：{code}，15分钟内有效。\")\n  File \"/app/app/services/mail_service.py\", line 22, in send\n    server.login(self.username, self.password)\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 739, in login\n    (code, resp) = self.auth(\n                   ^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 642, in auth\n    (code, resp) = self.docmd(\"AUTH\", mechanism + \" \" + response)\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 432, in docmd\n    return self.getreply()\n           ^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 405, in getreply\n    raise SMTPServerDisconnected(\"Connection unexpectedly closed\")\nsmtplib.SMTPServerDisconnected: Connection unexpectedly closed\n','175.43.169.126',NULL,'2026-06-10 13:34:42'),(3,'/api/users/code','GET /api/users/code','GET','{\'username\': \'\'}','Connection unexpectedly closed','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 88, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/auth.py\", line 73, in send_code\n    service.send_code(username)\n  File \"/app/app/services/user_service.py\", line 50, in send_code\n    self.mail.send(username, \"验证码\", f\"您的验证码是：{code}，15分钟内有效。\")\n  File \"/app/app/services/mail_service.py\", line 22, in send\n    server.login(self.username, self.password)\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 739, in login\n    (code, resp) = self.auth(\n                   ^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 642, in auth\n    (code, resp) = self.docmd(\"AUTH\", mechanism + \" \" + response)\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 432, in docmd\n    return self.getreply()\n           ^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 405, in getreply\n    raise SMTPServerDisconnected(\"Connection unexpectedly closed\")\nsmtplib.SMTPServerDisconnected: Connection unexpectedly closed\n','175.43.169.126',NULL,'2026-06-10 13:39:12'),(4,'/api/users/code','GET /api/users/code','GET','{\'username\': \'50891060@qq.com\'}','Connection unexpectedly closed','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 88, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/auth.py\", line 73, in send_code\n    service.send_code(username)\n  File \"/app/app/services/user_service.py\", line 50, in send_code\n    self.mail.send(username, \"验证码\", f\"您的验证码是：{code}，15分钟内有效。\")\n  File \"/app/app/services/mail_service.py\", line 22, in send\n    server.login(self.username, self.password)\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 739, in login\n    (code, resp) = self.auth(\n                   ^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 642, in auth\n    (code, resp) = self.docmd(\"AUTH\", mechanism + \" \" + response)\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 432, in docmd\n    return self.getreply()\n           ^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 405, in getreply\n    raise SMTPServerDisconnected(\"Connection unexpectedly closed\")\nsmtplib.SMTPServerDisconnected: Connection unexpectedly closed\n','175.43.169.126',NULL,'2026-06-10 13:41:53'),(5,'/api/users/code','GET /api/users/code','GET','{\'username\': \'\'}','Connection unexpectedly closed','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 88, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/auth.py\", line 73, in send_code\n    service.send_code(username)\n  File \"/app/app/services/user_service.py\", line 50, in send_code\n    self.mail.send(username, \"验证码\", f\"您的验证码是：{code}，15分钟内有效。\")\n  File \"/app/app/services/mail_service.py\", line 22, in send\n    server.login(self.username, self.password)\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 739, in login\n    (code, resp) = self.auth(\n                   ^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 642, in auth\n    (code, resp) = self.docmd(\"AUTH\", mechanism + \" \" + response)\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 432, in docmd\n    return self.getreply()\n           ^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/smtplib.py\", line 405, in getreply\n    raise SMTPServerDisconnected(\"Connection unexpectedly closed\")\nsmtplib.SMTPServerDisconnected: Connection unexpectedly closed\n','175.43.169.126',NULL,'2026-06-10 13:43:24'),(6,'/api/admin/categories','DELETE /api/admin/categories','DELETE','{}','分类下存在文章，无法删除','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/category.py\", line 48, in delete_categories\n    service.delete_categories(category_ids)\n  File \"/app/app/services/category_service.py\", line 60, in delete_categories\n    raise BizException(\"分类下存在文章，无法删除\")\napp.core.exceptions.BizException: 分类下存在文章，无法删除\n','175.43.169.126',NULL,'2026-06-10 14:04:05'),(7,'/api/admin/categories','DELETE /api/admin/categories','DELETE','{}','分类下存在文章，无法删除','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/category.py\", line 48, in delete_categories\n    service.delete_categories(category_ids)\n  File \"/app/app/services/category_service.py\", line 60, in delete_categories\n    raise BizException(\"分类下存在文章，无法删除\")\napp.core.exceptions.BizException: 分类下存在文章，无法删除\n','175.43.169.126',NULL,'2026-06-10 14:04:10'),(8,'/api/admin/categories','DELETE /api/admin/categories','DELETE','{}','分类下存在文章，无法删除','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/category.py\", line 48, in delete_categories\n    service.delete_categories(category_ids)\n  File \"/app/app/services/category_service.py\", line 60, in delete_categories\n    raise BizException(\"分类下存在文章，无法删除\")\napp.core.exceptions.BizException: 分类下存在文章，无法删除\n','175.43.169.126',NULL,'2026-06-10 14:04:13'),(9,'/api/admin/photos','POST /api/admin/photos','POST','{}','(pymysql.err.DataError) (1406, \"Data too long for column \'photo_name\' at row 1\")\n[SQL: INSERT INTO t_photo (album_id, photo_name, photo_desc, photo_src, is_delete, create_time, update_time) VALUES (%(album_id)s, %(photo_name)s, %(photo_desc)s, %(photo_src','Traceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1969, in _exec_single_context\n    self.dialect.do_execute(\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/default.py\", line 952, in do_execute\n    cursor.execute(statement, parameters)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/cursors.py\", line 159, in execute\n    result = self._query(query)\n             ^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/cursors.py\", line 330, in _query\n    conn.query(q)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 582, in query\n    self._affected_rows = self._read_query_result(unbuffered=unbuffered)\n                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 847, in _read_query_result\n    result.read()\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 1245, in read\n    first_packet = self.connection._read_packet()\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 803, in _read_packet\n    packet.raise_for_error()\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/protocol.py\", line 219, in raise_for_error\n    err.raise_mysql_exception(self._data)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/err.py\", line 154, in raise_mysql_exception\n    raise errorclass(errno, errval, sqlstate=sqlstate)\npymysql.err.DataError: (1406, \"Data too long for column \'photo_name\' at row 1\")\n\nThe above exception was the direct cause of the following exception:\n\nTraceback (most recent call last):\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/errors.py\", line 164, in __call__\n    await self.app(scope, receive, _send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 191, in __call__\n    with recv_stream, send_stream, collapse_excgroups():\n  File \"/usr/local/lib/python3.11/contextlib.py\", line 158, in __exit__\n    self.gen.throw(typ, value, traceback)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_utils.py\", line 87, in collapse_excgroups\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 193, in __call__\n    response = await self.dispatch_func(request, call_next)\n               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/core/operation_log.py\", line 45, in log_operation_middleware\n    response = await call_next(request)\n               ^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 168, in call_next\n    raise app_exc from app_exc.__cause__ or app_exc.__context__\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/base.py\", line 144, in coro\n    await self.app(scope, receive_or_disconnect, send_no_error)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 96, in __call__\n    await self.simple_response(scope, receive, send, request_headers=headers)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/cors.py\", line 154, in simple_response\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/middleware/exceptions.py\", line 63, in __call__\n    await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/middleware/asyncexitstack.py\", line 18, in __call__\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 660, in __call__\n    await self.middleware_stack(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 680, in app\n    await route.handle(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/routing.py\", line 276, in handle\n    await self.app(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 134, in app\n    await wrap_app_handling_exceptions(app, request)(scope, receive, send)\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 53, in wrapped_app\n    raise exc\n  File \"/usr/local/lib/python3.11/site-packages/starlette/_exception_handler.py\", line 42, in wrapped_app\n    await app(scope, receive, sender)\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 120, in app\n    response = await f(request)\n               ^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 674, in app\n    raw_response = await run_endpoint_function(\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/fastapi/routing.py\", line 328, in run_endpoint_function\n    return await dependant.call(**values)\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/app/app/api/v1/photo.py\", line 110, in save_photos\n    service.save_photos(vo)\n  File \"/app/app/services/photo_service.py\", line 127, in save_photos\n    self.db.commit()\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 2034, in commit\n    trans.commit(_to_root=True)\n  File \"<string>\", line 2, in commit\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/state_changes.py\", line 137, in _go\n    ret_value = fn(self, *arg, **kw)\n                ^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 1315, in commit\n    self._prepare_impl()\n  File \"<string>\", line 2, in _prepare_impl\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/state_changes.py\", line 137, in _go\n    ret_value = fn(self, *arg, **kw)\n                ^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 1290, in _prepare_impl\n    self.session.flush()\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 4352, in flush\n    self._flush(objects)\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 4487, in _flush\n    with util.safe_reraise():\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/util/langhelpers.py\", line 122, in __exit__\n    raise exc_value.with_traceback(exc_tb)\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/session.py\", line 4448, in _flush\n    flush_context.execute()\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/unitofwork.py\", line 465, in execute\n    rec.execute(self)\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/unitofwork.py\", line 641, in execute\n    util.preloaded.orm_persistence.save_obj(\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/persistence.py\", line 94, in save_obj\n    _emit_insert_statements(\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/orm/persistence.py\", line 1234, in _emit_insert_statements\n    result = connection.execute(\n             ^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1421, in execute\n    return meth(\n           ^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/sql/elements.py\", line 526, in _execute_on_connection\n    return connection._execute_clauseelement(\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1643, in _execute_clauseelement\n    ret = self._execute_context(\n          ^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1848, in _execute_context\n    return self._exec_single_context(\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1988, in _exec_single_context\n    self._handle_dbapi_exception(\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 2365, in _handle_dbapi_exception\n    raise sqlalchemy_exception.with_traceback(exc_info[2]) from e\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/base.py\", line 1969, in _exec_single_context\n    self.dialect.do_execute(\n  File \"/usr/local/lib/python3.11/site-packages/sqlalchemy/engine/default.py\", line 952, in do_execute\n    cursor.execute(statement, parameters)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/cursors.py\", line 159, in execute\n    result = self._query(query)\n             ^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/cursors.py\", line 330, in _query\n    conn.query(q)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 582, in query\n    self._affected_rows = self._read_query_result(unbuffered=unbuffered)\n                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 847, in _read_query_result\n    result.read()\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 1245, in read\n    first_packet = self.connection._read_packet()\n                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/connections.py\", line 803, in _read_packet\n    packet.raise_for_error()\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/protocol.py\", line 219, in raise_for_error\n    err.raise_mysql_exception(self._data)\n  File \"/usr/local/lib/python3.11/site-packages/pymysql/err.py\", line 154, in raise_mysql_exception\n    raise errorclass(errno, errval, sqlstate=sqlstate)\nsqlalchemy.exc.DataError: (pymysql.err.DataError) (1406, \"Data too long for column \'photo_name\' at row 1\")\n[SQL: INSERT INTO t_photo (album_id, photo_name, photo_desc, photo_src, is_delete, create_time, update_time) VALUES (%(album_id)s, %(photo_name)s, %(photo_desc)s, %(photo_src)s, %(is_delete)s, %(create_time)s, %(update_time)s)]\n[parameters: {\'album_id\': 10, \'photo_name\': \'7a1ac2723c265f86a89f82d65a4e98ba.jpg\', \'photo_desc\': None, \'photo_src\': \'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/7a1ac2723c265f86a89f82d65a4e98ba.jpg\', \'is_delete\': 0, \'create_time\': datetime.datetime(2026, 6, 10, 14, 7, 5, 464494), \'update_time\': datetime.datetime(2026, 6, 10, 14, 7, 5, 464499)}]\n(Background on this error at: https://sqlalche.me/e/20/9h9h)\n','175.43.169.126',NULL,'2026-06-10 14:07:05');
/*!40000 ALTER TABLE `t_exception_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_friend_link`
--

DROP TABLE IF EXISTS `t_friend_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_friend_link` (
  `id` int NOT NULL AUTO_INCREMENT,
  `link_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '链接名',
  `link_avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '链接头像',
  `link_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '链接地址',
  `link_intro` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '链接介绍',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `fk_friend_link_user` (`link_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_friend_link`
--

LOCK TABLES `t_friend_link` WRITE;
/*!40000 ALTER TABLE `t_friend_link` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_friend_link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_job`
--

DROP TABLE IF EXISTS `t_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_job` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` tinyint(1) DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` tinyint(1) DEFAULT '1' COMMENT '是否并发执行（0禁止 1允许）',
  `status` tinyint(1) DEFAULT '0' COMMENT '状态（0暂停 1正常）',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`id`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_job`
--

LOCK TABLES `t_job` WRITE;
/*!40000 ALTER TABLE `t_job` DISABLE KEYS */;
INSERT INTO `t_job` VALUES (81,'统计用户地域分布','默认','auroraQuartz.statisticalUserArea','0 0,30 * * * ?',3,1,1,'2022-08-11 21:49:27','2022-08-13 08:49:47','统计用户的地域分布'),(82,'统计访问量','默认','auroraQuartz.saveUniqueView','0 0 0 * * ?',3,1,1,'2022-08-12 16:35:11',NULL,'向数据库中写入每天的访问量'),(83,'清空redis访客记录','默认','auroraQuartz.clear','0 0 1 * * ?',3,1,1,'2022-08-12 16:36:30','2022-08-13 08:47:48','清空redis访客记录'),(84,'百度SEO','默认','auroraQuartz.baiduSeo','0 0/10 * * * ?',3,1,1,'2022-08-13 21:19:08','2022-08-19 14:13:52','百度SEO'),(85,'清理定时任务日志','默认','auroraQuartz.clearJobLogs','0 0 0 * * ?',3,1,1,'2022-08-13 21:26:21',NULL,'清理定时任务日志');
/*!40000 ALTER TABLE `t_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_job_log`
--

DROP TABLE IF EXISTS `t_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_job_log` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_id` int NOT NULL COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `status` tinyint(1) DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6175 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_job_log`
--

LOCK TABLES `t_job_log` WRITE;
/*!40000 ALTER TABLE `t_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_job_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_menu`
--

DROP TABLE IF EXISTS `t_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_menu` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名',
  `path` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单路径',
  `component` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '组件',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单icon',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_num` tinyint(1) NOT NULL COMMENT '排序',
  `parent_id` int DEFAULT NULL COMMENT '父id',
  `is_hidden` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否隐藏  0否1是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=226 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_menu`
--

LOCK TABLES `t_menu` WRITE;
/*!40000 ALTER TABLE `t_menu` DISABLE KEYS */;
INSERT INTO `t_menu` VALUES (1,'首页','/','/home/Home.vue','el-icon-myshouye','2021-01-26 17:06:51','2022-07-27 16:33:11',1,NULL,0),(2,'文章管理','/article-submenu','Layout','el-icon-mywenzhang-copy','2021-01-25 20:43:07','2022-07-27 16:32:55',2,NULL,0),(3,'消息管理','/message-submenu','Layout','el-icon-myxiaoxi','2021-01-25 20:44:17','2022-07-27 16:32:57',3,NULL,0),(4,'系统管理','/system-submenu','Layout','el-icon-myshezhi','2021-01-25 20:45:57','2021-01-25 20:45:59',5,NULL,0),(5,'个人中心','/setting','/setting/Setting.vue','el-icon-myuser','2021-01-26 17:22:38','2021-01-26 17:22:41',7,NULL,0),(6,'发布文章','/articles','/article/Article.vue','el-icon-myfabiaowenzhang','2021-01-26 14:30:48','2021-01-26 14:30:51',1,2,0),(7,'修改文章','/articles/*','/article/Article.vue','el-icon-myfabiaowenzhang','2021-01-26 14:31:32','2022-07-28 16:28:06',2,2,1),(8,'文章列表','/article-list','/article/ArticleList.vue','el-icon-mywenzhangliebiao','2021-01-26 14:32:13','2021-01-26 14:32:16',3,2,0),(9,'分类管理','/categories','/category/Category.vue','el-icon-myfenlei','2021-01-26 14:33:42','2021-01-26 14:33:43',4,2,0),(10,'标签管理','/tags','/tag/Tag.vue','el-icon-myicontag','2021-01-26 14:34:33','2021-01-26 14:34:36',5,2,0),(11,'评论管理','/comments','/comment/Comment.vue','el-icon-mypinglunzu','2021-01-26 14:35:31','2021-01-26 14:35:34',1,3,0),(13,'用户列表','/users','/user/User.vue','el-icon-myyonghuliebiao','2021-01-26 14:38:09','2021-01-26 14:38:12',1,202,0),(14,'角色管理','/roles','/role/Role.vue','el-icon-myjiaoseliebiao','2021-01-26 14:39:01','2021-01-26 14:39:03',2,213,0),(15,'接口管理','/resources','/resource/Resource.vue','el-icon-myjiekouguanli','2021-01-26 14:40:14','2021-08-07 20:00:28',2,213,0),(16,'菜单管理','/menus','/menu/Menu.vue','el-icon-mycaidan','2021-01-26 14:40:54','2021-08-07 10:18:49',2,213,0),(17,'友链管理','/links','/friendLink/FriendLink.vue','el-icon-mydashujukeshihuaico-','2021-01-26 14:41:35','2021-01-26 14:41:37',3,4,0),(18,'关于我','/about','/about/About.vue','el-icon-myguanyuwo','2021-01-26 14:42:05','2021-01-26 14:42:10',4,4,0),(19,'日志管理','/log-submenu','Layout','el-icon-myguanyuwo','2021-01-31 21:33:56','2021-01-31 21:33:59',6,NULL,0),(20,'操作日志','/operation/log','/log/OperationLog.vue','el-icon-myguanyuwo','2021-01-31 15:53:21','2022-07-28 10:51:28',1,19,0),(201,'在线用户','/online/users','/user/Online.vue','el-icon-myyonghuliebiao','2021-02-05 14:59:51','2021-02-05 14:59:53',7,202,0),(202,'用户管理','/users-submenu','Layout','el-icon-myyonghuliebiao','2021-02-06 23:44:59','2022-07-27 16:32:59',4,NULL,0),(205,'相册管理','/album-submenu','Layout','el-icon-myimage-fill','2021-08-03 15:10:54','2021-08-07 20:02:06',5,NULL,0),(206,'相册列表','/albums','/album/Album.vue','el-icon-myzhaopian','2021-08-03 20:29:19','2021-08-04 11:45:47',1,205,0),(208,'照片管理','/albums/:albumId','/album/Photo.vue','el-icon-myzhaopian','2021-08-03 21:37:47','2021-08-05 10:24:08',1,205,1),(209,'定时任务','/quartz','/quartz/Quartz.vue','el-icon-myyemianpeizhi','2021-08-04 11:36:27','2021-08-07 20:01:26',2,4,0),(210,'照片回收站','/photos/delete','/album/Delete.vue','el-icon-myhuishouzhan','2021-08-05 13:55:19',NULL,3,205,1),(213,'权限管理','/permission-submenu','Layout','el-icon-mydaohanglantubiao_quanxianguanli','2021-08-07 19:56:55','2021-08-07 19:59:40',4,NULL,0),(214,'网站管理','/website','/website/Website.vue','el-icon-myxitong','2021-08-07 20:06:41',NULL,1,4,0),(220,'定时任务日志','/quartz/log/:quartzId','/log/QuartzLog.vue','el-icon-myguanyuwo','2022-07-28 10:53:23','2022-08-05 10:27:47',2,19,1),(221,'说说管理','/talk-submenu','Layout','el-icon-mypinglun','2022-08-15 17:27:10','2022-08-15 17:27:39',3,NULL,0),(222,'说说列表','/talk-list','/talk/TalkList.vue','el-icon-myiconfontdongtaidianji','2022-08-15 17:29:05',NULL,1,221,0),(223,'发布说说','/talks','/talk/Talk.vue','el-icon-myfabusekuai','2022-08-15 17:34:26','2022-08-16 16:06:04',2,221,0),(224,'修改说说','/talks/:talkId','/talk/Talk.vue','el-icon-myfabusekuai','2022-08-16 16:06:59','2022-08-16 16:08:21',3,221,1),(225,'异常日志','/exception/log','/log/ExceptionLog.vue','el-icon-myguanyuwo','2022-08-25 13:40:08','2022-08-25 13:40:31',1,19,0);
/*!40000 ALTER TABLE `t_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_operation_log`
--

DROP TABLE IF EXISTS `t_operation_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_operation_log` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `opt_module` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作模块',
  `opt_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作类型',
  `opt_uri` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作url',
  `opt_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作方法',
  `opt_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作描述',
  `request_param` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '请求参数',
  `request_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '请求方式',
  `response_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '返回数据',
  `user_id` int NOT NULL COMMENT '用户id',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作ip',
  `ip_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作地址',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1772 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_operation_log`
--

LOCK TABLES `t_operation_log` WRITE;
/*!40000 ALTER TABLE `t_operation_log` DISABLE KEYS */;
INSERT INTO `t_operation_log` VALUES (1671,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:26:31','2026-06-10 13:26:31'),(1672,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:26:33','2026-06-10 13:26:33'),(1673,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:26:53','2026-06-10 13:26:53'),(1674,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:26:55','2026-06-10 13:26:55'),(1675,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:26:57','2026-06-10 13:26:57'),(1676,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:28:52','2026-06-10 13:28:52'),(1677,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:29:11','2026-06-10 13:29:11'),(1678,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:29:13','2026-06-10 13:29:13'),(1679,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:29:15','2026-06-10 13:29:15'),(1680,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:29:18','2026-06-10 13:29:18'),(1681,'文章模块','修改','/api/admin/articles','PUT /api/admin/articles','修改文章模块','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:31:44','2026-06-10 13:31:44'),(1682,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:32:15','2026-06-10 13:32:15'),(1683,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:32:15','2026-06-10 13:32:15'),(1684,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:32:25','2026-06-10 13:32:25'),(1685,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:32:40','2026-06-10 13:32:40'),(1686,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:33:17','2026-06-10 13:33:17'),(1687,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:42:24','2026-06-10 13:42:24'),(1688,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:42:38','2026-06-10 13:42:38'),(1689,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:57:28','2026-06-10 13:57:28'),(1690,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 13:59:11','2026-06-10 13:59:11'),(1691,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:00:09','2026-06-10 14:00:09'),(1692,'文章模块','修改','/api/admin/articles','PUT /api/admin/articles','修改文章模块','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:00:20','2026-06-10 14:00:20'),(1693,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:00:57','2026-06-10 14:00:57'),(1694,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:01:20','2026-06-10 14:01:20'),(1695,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:01:47','2026-06-10 14:01:47'),(1696,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:01:55','2026-06-10 14:01:55'),(1697,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:02:20','2026-06-10 14:02:20'),(1698,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:02:39','2026-06-10 14:02:39'),(1699,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:03:23','2026-06-10 14:03:23'),(1700,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:03:29','2026-06-10 14:03:29'),(1701,'标签模块','删除','/api/admin/tags','DELETE /api/admin/tags','删除标签模块','{}','DELETE','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:03:59','2026-06-10 14:03:59'),(1702,'标签模块','删除','/api/admin/tags','DELETE /api/admin/tags','删除标签模块','{}','DELETE','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:04:01','2026-06-10 14:04:01'),(1703,'分类模块','删除','/api/admin/categories','DELETE /api/admin/categories','删除分类模块','{}','DELETE','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:04:05','2026-06-10 14:04:05'),(1704,'分类模块','删除','/api/admin/categories','DELETE /api/admin/categories','删除分类模块','{}','DELETE','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:04:10','2026-06-10 14:04:10'),(1705,'分类模块','删除','/api/admin/categories','DELETE /api/admin/categories','删除分类模块','{}','DELETE','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:04:13','2026-06-10 14:04:13'),(1706,'文章模块','新增','/api/admin/articles/export','POST /api/admin/articles/export','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:05:04','2026-06-10 14:05:04'),(1707,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:05:34','2026-06-10 14:05:34'),(1708,'相册模块','新增','/api/admin/photos/albums/upload','POST /api/admin/photos/albums/upload','新增相册模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:06:52','2026-06-10 14:06:52'),(1709,'相册模块','新增','/api/admin/photos/albums','POST /api/admin/photos/albums','新增相册模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:06:52','2026-06-10 14:06:52'),(1710,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:02','2026-06-10 14:07:02'),(1711,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:02','2026-06-10 14:07:02'),(1712,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:02','2026-06-10 14:07:02'),(1713,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:02','2026-06-10 14:07:02'),(1714,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1715,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1716,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1717,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1718,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1719,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:03','2026-06-10 14:07:03'),(1720,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:04','2026-06-10 14:07:04'),(1721,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:07:04','2026-06-10 14:07:04'),(1722,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:33','2026-06-10 14:13:33'),(1723,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:33','2026-06-10 14:13:33'),(1724,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1725,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1726,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1727,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1728,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1729,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:34','2026-06-10 14:13:34'),(1730,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:35','2026-06-10 14:13:35'),(1731,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:35','2026-06-10 14:13:35'),(1732,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:35','2026-06-10 14:13:35'),(1733,'照片模块','新增','/api/admin/photos/upload','POST /api/admin/photos/upload','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:35','2026-06-10 14:13:35'),(1734,'照片模块','新增','/api/admin/photos','POST /api/admin/photos','新增照片模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:13:36','2026-06-10 14:13:36'),(1735,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:14:26','2026-06-10 14:14:26'),(1736,'文章模块','修改','/api/admin/articles/topAndFeatured','PUT /api/admin/articles/topAndFeatured','修改文章模块','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:14:30','2026-06-10 14:14:30'),(1737,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:15:38','2026-06-10 14:15:38'),(1738,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:15:43','2026-06-10 14:15:43'),(1739,'文章模块','修改','/api/admin/articles/topAndFeatured','PUT /api/admin/articles/topAndFeatured','修改文章模块','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:15:46','2026-06-10 14:15:46'),(1740,'关于页面','修改','/api/admin/about','PUT /api/admin/about','修改关于页面','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:16:47','2026-06-10 14:16:47'),(1741,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:16','2026-06-10 14:17:16'),(1742,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:16','2026-06-10 14:17:16'),(1743,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:16','2026-06-10 14:17:16'),(1744,'文章模块','新增','/api/admin/articles/import','POST /api/admin/articles/import','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:16','2026-06-10 14:17:16'),(1745,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:42','2026-06-10 14:17:42'),(1746,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:17:44','2026-06-10 14:17:44'),(1747,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:04','2026-06-10 14:18:04'),(1748,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:06','2026-06-10 14:18:06'),(1749,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:23','2026-06-10 14:18:23'),(1750,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:24','2026-06-10 14:18:24'),(1751,'文章模块','新增','/api/admin/articles/images','POST /api/admin/articles/images','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:37','2026-06-10 14:18:37'),(1752,'文章模块','新增','/api/admin/articles','POST /api/admin/articles','新增文章模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:38','2026-06-10 14:18:38'),(1753,'文章模块','修改','/api/admin/articles/topAndFeatured','PUT /api/admin/articles/topAndFeatured','修改文章模块','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:18:55','2026-06-10 14:18:55'),(1754,'说说模块','新增','/api/admin/talks/images','POST /api/admin/talks/images','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:22:02','2026-06-10 14:22:02'),(1755,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:22:03','2026-06-10 14:22:03'),(1756,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:22:29','2026-06-10 14:22:29'),(1757,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:25:25','2026-06-10 14:25:25'),(1758,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:25:30','2026-06-10 14:25:30'),(1759,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:25:40','2026-06-10 14:25:40'),(1760,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:25:48','2026-06-10 14:25:48'),(1761,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:25:55','2026-06-10 14:25:55'),(1762,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:26:02','2026-06-10 14:26:02'),(1763,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:26:09','2026-06-10 14:26:09'),(1764,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:26:16','2026-06-10 14:26:16'),(1765,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:26:38','2026-06-10 14:26:38'),(1766,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:27:32','2026-06-10 14:27:32'),(1767,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:27:34','2026-06-10 14:27:34'),(1768,'其他','新增','/api/admin/config/images','POST /api/admin/config/images','新增其他','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:31:46','2026-06-10 14:31:46'),(1769,'网站配置','修改','/api/admin/website/config','PUT /api/admin/website/config','修改网站配置','{}','PUT','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:31:47','2026-06-10 14:31:47'),(1770,'说说模块','新增','/api/admin/talks/images','POST /api/admin/talks/images','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:34:22','2026-06-10 14:34:22'),(1771,'说说模块','新增','/api/admin/talks','POST /api/admin/talks','新增说说模块','{}','POST','',1,'邹凯鑫','175.43.169.126','','2026-06-10 14:34:23','2026-06-10 14:34:23');
/*!40000 ALTER TABLE `t_operation_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_photo`
--

DROP TABLE IF EXISTS `t_photo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_photo` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `album_id` int NOT NULL COMMENT '相册id',
  `photo_name` varchar(255) NOT NULL,
  `photo_desc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '照片描述',
  `photo_src` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '照片地址',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='照片';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_photo`
--

LOCK TABLES `t_photo` WRITE;
/*!40000 ALTER TABLE `t_photo` DISABLE KEYS */;
INSERT INTO `t_photo` VALUES (68,10,'7a1ac2723c265f86a89f82d65a4e98ba.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/7a1ac2723c265f86a89f82d65a4e98ba.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(69,10,'311268290f1ac529c7ba87f5989f7e9c.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/311268290f1ac529c7ba87f5989f7e9c.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(70,10,'9429430342c138b18f41aa11852ed097.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/9429430342c138b18f41aa11852ed097.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(71,10,'72a60a5cdda5b8fe9a2ba54ce4b17e93.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/72a60a5cdda5b8fe9a2ba54ce4b17e93.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(72,10,'5b72ec1f5c8bc8280c85aaf6717525ab.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/5b72ec1f5c8bc8280c85aaf6717525ab.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(73,10,'edb9295e3e2d67b78c873fe0024c6246.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/edb9295e3e2d67b78c873fe0024c6246.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(74,10,'897bcfafe854dddd3a1998a693a30bd1.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/897bcfafe854dddd3a1998a693a30bd1.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(75,10,'5c40a289e998af3c950b1a0d369000ac.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/5c40a289e998af3c950b1a0d369000ac.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(76,10,'08cd94edce560ec82d8ec34e66beb38b.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/08cd94edce560ec82d8ec34e66beb38b.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(77,10,'2d588d1a44ac946be3fafd31ab5d839f.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/2d588d1a44ac946be3fafd31ab5d839f.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(78,10,'dbd53d6bb092a510e79cb9949b7fb02c.png',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/dbd53d6bb092a510e79cb9949b7fb02c.png',0,'2026-06-10 14:13:36','2026-06-10 14:13:36'),(79,10,'c56c6f502073ba27b1870d05e67cb8b0.jpg',NULL,'https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/photos/c56c6f502073ba27b1870d05e67cb8b0.jpg',0,'2026-06-10 14:13:36','2026-06-10 14:13:36');
/*!40000 ALTER TABLE `t_photo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_photo_album`
--

DROP TABLE IF EXISTS `t_photo_album`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_photo_album` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `album_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '相册名',
  `album_desc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '相册描述',
  `album_cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '相册封面',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态值 1公开 2私密',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='相册';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_photo_album`
--

LOCK TABLES `t_photo_album` WRITE;
/*!40000 ALTER TABLE `t_photo_album` DISABLE KEYS */;
INSERT INTO `t_photo_album` VALUES (10,'壁纸','豪到你了吗小妹妹','https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/albums/dc08238dc4fbe7067a5efd512ab1383c.png',0,1,'2026-06-10 14:06:52','2026-06-10 14:06:52');
/*!40000 ALTER TABLE `t_photo_album` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_resource`
--

DROP TABLE IF EXISTS `t_resource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_resource` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `resource_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '资源名',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '权限路径',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '请求方式',
  `parent_id` int DEFAULT NULL COMMENT '父模块id',
  `is_anonymous` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否匿名访问 0否 1是',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1189 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_resource`
--

LOCK TABLES `t_resource` WRITE;
/*!40000 ALTER TABLE `t_resource` DISABLE KEYS */;
INSERT INTO `t_resource` VALUES (1050,'aurora信息',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1051,'分类模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1052,'友链模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1053,'定时任务日志模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1054,'定时任务模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1055,'异常处理模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1056,'操作日志模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1057,'文章模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1058,'标签模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1059,'照片模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1060,'用户信息模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1061,'用户账号模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1062,'相册模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1063,'菜单模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1064,'角色模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1065,'评论模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1066,'说说模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1067,'资源模块',NULL,NULL,NULL,0,'2022-08-19 22:26:21',NULL),(1068,'获取系统信息','/','GET',1050,1,'2022-08-19 22:26:22','2022-08-19 22:26:55'),(1069,'查看关于我信息','/about','GET',1050,1,'2022-08-19 22:26:22','2022-08-19 22:26:57'),(1070,'获取系统后台信息','/admin','GET',1050,0,'2022-08-19 22:26:22',NULL),(1071,'修改关于我信息','/admin/about','PUT',1050,0,'2022-08-19 22:26:22',NULL),(1072,'获取后台文章','/admin/articles','GET',1057,0,'2022-08-19 22:26:22',NULL),(1073,'保存和修改文章','/admin/articles','POST',1057,0,'2022-08-19 22:26:22',NULL),(1074,'删除或者恢复文章','/admin/articles','PUT',1057,0,'2022-08-19 22:26:22',NULL),(1075,'物理删除文章','/admin/articles/delete','DELETE',1057,0,'2022-08-19 22:26:22',NULL),(1076,'导出文章','/admin/articles/export','POST',1057,0,'2022-08-19 22:26:22',NULL),(1077,'上传文章图片','/admin/articles/images','POST',1057,0,'2022-08-19 22:26:22',NULL),(1078,'导入文章','/admin/articles/import','POST',1057,0,'2022-08-19 22:26:22',NULL),(1079,'修改文章是否置顶和推荐','/admin/articles/topAndFeatured','PUT',1057,0,'2022-08-19 22:26:22',NULL),(1080,'根据id查看后台文章','/admin/articles/*','GET',1057,0,'2022-08-19 22:26:22',NULL),(1081,'查看后台分类列表','/admin/categories','GET',1051,0,'2022-08-19 22:26:22',NULL),(1082,'添加或修改分类','/admin/categories','POST',1051,0,'2022-08-19 22:26:22',NULL),(1083,'删除分类','/admin/categories','DELETE',1051,0,'2022-08-19 22:26:22',NULL),(1084,'搜索文章分类','/admin/categories/search','GET',1051,0,'2022-08-19 22:26:22',NULL),(1085,'查询后台评论','/admin/comments','GET',1065,0,'2022-08-19 22:26:22',NULL),(1086,'删除评论','/admin/comments','DELETE',1065,0,'2022-08-19 22:26:22',NULL),(1087,'审核评论','/admin/comments/review','PUT',1065,0,'2022-08-19 22:26:22',NULL),(1088,'上传博客配置图片','/admin/config/images','POST',1050,0,'2022-08-19 22:26:22',NULL),(1089,'获取定时任务的日志列表','/admin/jobLogs','GET',1053,0,'2022-08-19 22:26:22',NULL),(1090,'删除定时任务的日志','/admin/jobLogs','DELETE',1053,0,'2022-08-19 22:26:22',NULL),(1091,'清除定时任务的日志','/admin/jobLogs/clean','DELETE',1053,0,'2022-08-19 22:26:22',NULL),(1092,'获取定时任务日志的所有组名','/admin/jobLogs/jobGroups','GET',1053,0,'2022-08-19 22:26:22',NULL),(1093,'获取任务列表','/admin/jobs','GET',1054,0,'2022-08-19 22:26:22',NULL),(1094,'添加定时任务','/admin/jobs','POST',1054,0,'2022-08-19 22:26:22',NULL),(1095,'修改定时任务','/admin/jobs','PUT',1054,0,'2022-08-19 22:26:22',NULL),(1096,'删除定时任务','/admin/jobs','DELETE',1054,0,'2022-08-19 22:26:22',NULL),(1097,'获取所有job分组','/admin/jobs/jobGroups','GET',1054,0,'2022-08-19 22:26:22',NULL),(1098,'执行某个任务','/admin/jobs/run','PUT',1054,0,'2022-08-19 22:26:22',NULL),(1099,'更改任务的状态','/admin/jobs/status','PUT',1054,0,'2022-08-19 22:26:22',NULL),(1100,'根据id获取任务','/admin/jobs/*','GET',1054,0,'2022-08-19 22:26:22',NULL),(1101,'查看后台友链列表','/admin/links','GET',1052,0,'2022-08-19 22:26:22',NULL),(1102,'保存或修改友链','/admin/links','POST',1052,0,'2022-08-19 22:26:22',NULL),(1103,'删除友链','/admin/links','DELETE',1052,0,'2022-08-19 22:26:22',NULL),(1104,'查看菜单列表','/admin/menus','GET',1063,0,'2022-08-19 22:26:22',NULL),(1105,'新增或修改菜单','/admin/menus','POST',1063,0,'2022-08-19 22:26:22',NULL),(1106,'修改目录是否隐藏','/admin/menus/isHidden','PUT',1063,0,'2022-08-19 22:26:22',NULL),(1107,'删除菜单','/admin/menus/*','DELETE',1063,0,'2022-08-19 22:26:22',NULL),(1108,'查看操作日志','/admin/operation/logs','GET',1056,0,'2022-08-19 22:26:22',NULL),(1109,'删除操作日志','/admin/operation/logs','DELETE',1056,0,'2022-08-19 22:26:22',NULL),(1110,'根据相册id获取照片列表','/admin/photos','GET',1059,0,'2022-08-19 22:26:22',NULL),(1111,'保存照片','/admin/photos','POST',1059,0,'2022-08-19 22:26:22',NULL),(1112,'更新照片信息','/admin/photos','PUT',1059,0,'2022-08-19 22:26:22',NULL),(1113,'删除照片','/admin/photos','DELETE',1059,0,'2022-08-19 22:26:22',NULL),(1114,'移动照片相册','/admin/photos/album','PUT',1059,0,'2022-08-19 22:26:22',NULL),(1115,'查看后台相册列表','/admin/photos/albums','GET',1062,0,'2022-08-19 22:26:22',NULL),(1116,'保存或更新相册','/admin/photos/albums','POST',1062,0,'2022-08-19 22:26:22',NULL),(1117,'上传相册封面','/admin/photos/albums/cover','POST',1062,0,'2022-08-19 22:26:22',NULL),(1118,'获取后台相册列表信息','/admin/photos/albums/info','GET',1062,0,'2022-08-19 22:26:22',NULL),(1119,'根据id删除相册','/admin/photos/albums/*','DELETE',1062,0,'2022-08-19 22:26:22',NULL),(1120,'根据id获取后台相册信息','/admin/photos/albums/*/info','GET',1062,0,'2022-08-19 22:26:22',NULL),(1121,'更新照片删除状态','/admin/photos/delete','PUT',1059,0,'2022-08-19 22:26:22',NULL),(1122,'查看资源列表','/admin/resources','GET',1067,0,'2022-08-19 22:26:22',NULL),(1123,'新增或修改资源','/admin/resources','POST',1067,0,'2022-08-19 22:26:22',NULL),(1124,'删除资源','/admin/resources/*','DELETE',1067,0,'2022-08-19 22:26:22',NULL),(1125,'保存或更新角色','/admin/role','POST',1064,0,'2022-08-19 22:26:22',NULL),(1126,'查看角色菜单选项','/admin/role/menus','GET',1063,0,'2022-08-19 22:26:22',NULL),(1127,'查看角色资源选项','/admin/role/resources','GET',1067,0,'2022-08-19 22:26:22',NULL),(1128,'查询角色列表','/admin/roles','GET',1064,0,'2022-08-19 22:26:22',NULL),(1129,'删除角色','/admin/roles','DELETE',1064,0,'2022-08-19 22:26:22',NULL),(1130,'查询后台标签列表','/admin/tags','GET',1058,0,'2022-08-19 22:26:22',NULL),(1131,'添加或修改标签','/admin/tags','POST',1058,0,'2022-08-19 22:26:22',NULL),(1132,'删除标签','/admin/tags','DELETE',1058,0,'2022-08-19 22:26:22',NULL),(1133,'搜索文章标签','/admin/tags/search','GET',1058,0,'2022-08-19 22:26:22',NULL),(1134,'查看后台说说','/admin/talks','GET',1066,0,'2022-08-19 22:26:22',NULL),(1135,'保存或修改说说','/admin/talks','POST',1066,0,'2022-08-19 22:26:22',NULL),(1136,'删除说说','/admin/talks','DELETE',1066,0,'2022-08-19 22:26:22',NULL),(1137,'上传说说图片','/admin/talks/images','POST',1066,0,'2022-08-19 22:26:22',NULL),(1138,'根据id查看后台说说','/admin/talks/*','GET',1066,1,'2022-08-19 22:26:22','2022-08-19 22:33:52'),(1139,'查看当前用户菜单','/admin/user/menus','GET',1063,0,'2022-08-19 22:26:22',NULL),(1140,'查询后台用户列表','/admin/users','GET',1061,0,'2022-08-19 22:26:22',NULL),(1141,'获取用户区域分布','/admin/users/area','GET',1061,0,'2022-08-19 22:26:22',NULL),(1142,'修改用户禁用状态','/admin/users/disable','PUT',1060,0,'2022-08-19 22:26:22',NULL),(1143,'查看在线用户','/admin/users/online','GET',1060,0,'2022-08-19 22:26:22',NULL),(1144,'修改管理员密码','/admin/users/password','PUT',1061,0,'2022-08-19 22:26:22',NULL),(1145,'查询用户角色选项','/admin/users/role','GET',1064,0,'2022-08-19 22:26:22',NULL),(1146,'修改用户角色','/admin/users/role','PUT',1060,0,'2022-08-19 22:26:22',NULL),(1147,'下线用户','/admin/users/*/online','DELETE',1060,0,'2022-08-19 22:26:22',NULL),(1148,'获取网站配置','/admin/website/config','GET',1050,0,'2022-08-19 22:26:22',NULL),(1149,'更新网站配置','/admin/website/config','PUT',1050,0,'2022-08-19 22:26:22',NULL),(1150,'根据相册id查看照片列表','/albums/*/photos','GET',1059,1,'2022-08-19 22:26:22','2022-08-19 22:27:54'),(1151,'获取所有文章归档','/archives/all','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:35'),(1152,'获取所有文章','/articles/all','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:37'),(1153,'根据分类id获取文章','/articles/categoryId','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:38'),(1154,'搜索文章','/articles/search','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:40'),(1155,'根据标签id获取文章','/articles/tagId','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:40'),(1156,'获取置顶和推荐文章','/articles/topAndFeatured','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:41'),(1157,'根据id获取文章','/articles/*','GET',1057,1,'2022-08-19 22:26:22','2022-08-19 22:27:42'),(1158,'/处理BizException','/bizException','GET',1055,0,'2022-08-19 22:26:22',NULL),(1159,'/处理BizException','/bizException','HEAD',1055,0,'2022-08-19 22:26:22',NULL),(1160,'/处理BizException','/bizException','POST',1055,0,'2022-08-19 22:26:22',NULL),(1161,'/处理BizException','/bizException','PUT',1055,0,'2022-08-19 22:26:22',NULL),(1162,'/处理BizException','/bizException','DELETE',1055,0,'2022-08-19 22:26:22',NULL),(1163,'/处理BizException','/bizException','OPTIONS',1055,0,'2022-08-19 22:26:22',NULL),(1164,'/处理BizException','/bizException','PATCH',1055,0,'2022-08-19 22:26:22',NULL),(1165,'获取所有分类','/categories/all','GET',1051,1,'2022-08-19 22:26:22','2022-08-19 22:27:05'),(1166,'获取评论','/comments','GET',1065,1,'2022-08-19 22:26:22','2022-08-19 22:33:50'),(1167,'添加评论','/comments/save','POST',1065,0,'2022-08-19 22:26:22','2022-08-19 22:33:47'),(1168,'获取前七个评论','/comments/topSeven','GET',1065,1,'2022-08-19 22:26:22','2022-08-19 22:33:44'),(1169,'查看友链列表','/links','GET',1052,1,'2022-08-19 22:26:22','2022-08-19 22:27:13'),(1170,'获取相册列表','/photos/albums','GET',1062,1,'2022-08-19 22:26:22','2022-08-19 22:28:25'),(1171,'report','/report','POST',1050,1,'2022-08-19 22:26:22','2022-08-19 22:27:00'),(1172,'获取所有标签','/tags/all','GET',1058,1,'2022-08-19 22:26:22','2022-08-19 22:31:23'),(1173,'获取前十个标签','/tags/topTen','GET',1058,1,'2022-08-19 22:26:22','2022-08-19 22:31:27'),(1174,'查看说说列表','/talks','GET',1066,1,'2022-08-19 22:26:22','2022-08-19 22:28:38'),(1175,'根据id查看说说','/talks/*','GET',1066,1,'2022-08-19 22:26:22','2022-08-19 22:28:38'),(1176,'更新用户头像','/users/avatar','POST',1060,1,'2022-08-19 22:26:22','2022-08-19 22:28:05'),(1177,'发送邮箱验证码','/users/code','GET',1061,1,'2022-08-19 22:26:22','2022-08-19 22:28:15'),(1178,'绑定用户邮箱','/users/email','PUT',1060,1,'2022-08-19 22:26:22','2022-08-19 22:28:06'),(1179,'更新用户信息','/users/info','PUT',1060,1,'2022-08-19 22:26:22','2022-08-19 22:28:07'),(1180,'根据id获取用户信息','/users/info/*','GET',1060,1,'2022-08-19 22:26:22','2022-08-19 22:28:07'),(1181,'用户登出','/users/logout','POST',1061,1,'2022-08-19 22:26:22','2022-08-19 22:28:15'),(1182,'qq登录','/users/oauth/qq','POST',1061,1,'2022-08-19 22:26:22','2022-08-19 22:28:16'),(1183,'修改密码','/users/password','PUT',1061,1,'2022-08-19 22:26:22','2022-08-19 22:28:18'),(1184,'用户注册','/users/register','POST',1061,1,'2022-08-19 22:26:22','2022-08-19 22:28:17'),(1185,'修改用户的订阅状态','/users/subscribe','PUT',1060,1,'2022-08-19 22:26:22','2022-08-19 22:28:08'),(1186,'异常日志模块',NULL,NULL,NULL,0,'2022-08-25 15:13:40',NULL),(1187,'获取异常日志','/admin/exception/logs','GET',1186,0,'2022-08-25 15:14:27',NULL),(1188,'删除异常日志','/admin/exception/logs','DELETE',1186,0,'2022-08-25 15:14:59',NULL);
/*!40000 ALTER TABLE `t_resource` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_role`
--

DROP TABLE IF EXISTS `t_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_role` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `role_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名',
  `is_disable` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否禁用  0否 1是',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_role`
--

LOCK TABLES `t_role` WRITE;
/*!40000 ALTER TABLE `t_role` DISABLE KEYS */;
INSERT INTO `t_role` VALUES (1,'admin',0,'2022-07-20 13:25:19','2022-08-16 16:07:49'),(2,'user',0,'2022-07-20 13:25:40','2022-08-19 22:55:26'),(14,'test',0,'2022-08-19 21:48:14','2022-08-19 22:38:15');
/*!40000 ALTER TABLE `t_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_role_menu`
--

DROP TABLE IF EXISTS `t_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_role_menu` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_id` int DEFAULT NULL COMMENT '角色id',
  `menu_id` int DEFAULT NULL COMMENT '菜单id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2886 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_role_menu`
--

LOCK TABLES `t_role_menu` WRITE;
/*!40000 ALTER TABLE `t_role_menu` DISABLE KEYS */;
INSERT INTO `t_role_menu` VALUES (2784,1,1),(2785,1,2),(2786,1,6),(2787,1,7),(2788,1,8),(2789,1,9),(2790,1,10),(2791,1,3),(2792,1,11),(2793,1,221),(2794,1,222),(2795,1,223),(2796,1,224),(2797,1,202),(2798,1,13),(2799,1,201),(2800,1,213),(2801,1,14),(2802,1,15),(2803,1,16),(2804,1,4),(2805,1,214),(2806,1,209),(2807,1,17),(2808,1,18),(2809,1,205),(2810,1,206),(2811,1,208),(2812,1,210),(2813,1,19),(2814,1,20),(2815,1,225),(2816,1,220),(2817,1,5),(2852,14,1),(2853,14,2),(2854,14,6),(2855,14,7),(2856,14,8),(2857,14,9),(2858,14,10),(2859,14,3),(2860,14,11),(2861,14,221),(2862,14,222),(2863,14,223),(2864,14,224),(2865,14,202),(2866,14,13),(2867,14,201),(2868,14,213),(2869,14,14),(2870,14,15),(2871,14,16),(2872,14,4),(2873,14,214),(2874,14,209),(2875,14,17),(2876,14,18),(2877,14,205),(2878,14,206),(2879,14,208),(2880,14,210),(2881,14,19),(2882,14,20),(2883,14,225),(2884,14,220),(2885,14,5);
/*!40000 ALTER TABLE `t_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_role_resource`
--

DROP TABLE IF EXISTS `t_role_resource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_role_resource` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int DEFAULT NULL COMMENT '角色id',
  `resource_id` int DEFAULT NULL COMMENT '权限id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5547 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_role_resource`
--

LOCK TABLES `t_role_resource` WRITE;
/*!40000 ALTER TABLE `t_role_resource` DISABLE KEYS */;
INSERT INTO `t_role_resource` VALUES (5406,2,1146),(5407,2,1167),(5408,1,1050),(5409,1,1070),(5410,1,1071),(5411,1,1088),(5412,1,1148),(5413,1,1149),(5414,1,1051),(5415,1,1081),(5416,1,1082),(5417,1,1083),(5418,1,1084),(5419,1,1052),(5420,1,1101),(5421,1,1102),(5422,1,1103),(5423,1,1053),(5424,1,1089),(5425,1,1090),(5426,1,1091),(5427,1,1092),(5428,1,1054),(5429,1,1093),(5430,1,1094),(5431,1,1095),(5432,1,1096),(5433,1,1097),(5434,1,1098),(5435,1,1099),(5436,1,1100),(5437,1,1055),(5438,1,1158),(5439,1,1159),(5440,1,1160),(5441,1,1161),(5442,1,1162),(5443,1,1163),(5444,1,1164),(5445,1,1056),(5446,1,1108),(5447,1,1109),(5448,1,1057),(5449,1,1072),(5450,1,1073),(5451,1,1074),(5452,1,1075),(5453,1,1076),(5454,1,1077),(5455,1,1078),(5456,1,1079),(5457,1,1080),(5458,1,1058),(5459,1,1130),(5460,1,1131),(5461,1,1132),(5462,1,1133),(5463,1,1059),(5464,1,1110),(5465,1,1111),(5466,1,1112),(5467,1,1113),(5468,1,1114),(5469,1,1121),(5470,1,1060),(5471,1,1142),(5472,1,1143),(5473,1,1146),(5474,1,1147),(5475,1,1061),(5476,1,1140),(5477,1,1141),(5478,1,1144),(5479,1,1062),(5480,1,1115),(5481,1,1116),(5482,1,1117),(5483,1,1118),(5484,1,1119),(5485,1,1120),(5486,1,1063),(5487,1,1104),(5488,1,1105),(5489,1,1106),(5490,1,1107),(5491,1,1126),(5492,1,1139),(5493,1,1064),(5494,1,1125),(5495,1,1128),(5496,1,1129),(5497,1,1145),(5498,1,1065),(5499,1,1085),(5500,1,1086),(5501,1,1087),(5502,1,1167),(5503,1,1066),(5504,1,1134),(5505,1,1135),(5506,1,1136),(5507,1,1137),(5508,1,1067),(5509,1,1122),(5510,1,1123),(5511,1,1124),(5512,1,1127),(5513,1,1186),(5514,1,1187),(5515,1,1188),(5516,14,1070),(5517,14,1148),(5518,14,1081),(5519,14,1084),(5520,14,1101),(5521,14,1089),(5522,14,1092),(5523,14,1093),(5524,14,1097),(5525,14,1100),(5526,14,1108),(5527,14,1072),(5528,14,1080),(5529,14,1130),(5530,14,1133),(5531,14,1110),(5532,14,1143),(5533,14,1140),(5534,14,1141),(5535,14,1115),(5536,14,1118),(5537,14,1104),(5538,14,1126),(5539,14,1139),(5540,14,1128),(5541,14,1145),(5542,14,1085),(5543,14,1134),(5544,14,1122),(5545,14,1127),(5546,14,1187);
/*!40000 ALTER TABLE `t_role_resource` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_tag`
--

DROP TABLE IF EXISTS `t_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_tag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tag_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签名',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_tag`
--

LOCK TABLES `t_tag` WRITE;
/*!40000 ALTER TABLE `t_tag` DISABLE KEYS */;
INSERT INTO `t_tag` VALUES (43,'Python','2026-06-10 14:00:09','2026-06-10 14:00:09'),(44,'css/html','2026-06-10 14:00:09','2026-06-10 14:00:09'),(45,'Vue','2026-06-10 14:00:09','2026-06-10 14:00:09'),(46,'Docker','2026-06-10 14:02:39','2026-06-10 14:02:39'),(47,'Docker-compose','2026-06-10 14:02:39','2026-06-10 14:02:39'),(48,'Type Hints','2026-06-10 14:03:29','2026-06-10 14:03:29'),(49,'Pydantic','2026-06-10 14:03:29','2026-06-10 14:03:29'),(50,'云计算','2026-06-10 14:15:43','2026-06-10 14:15:43'),(51,'JavaScript','2026-06-10 14:17:16','2026-06-10 14:17:16'),(52,'Element UI','2026-06-10 14:17:16','2026-06-10 14:17:16'),(53,'Git','2026-06-10 14:17:16','2026-06-10 14:17:16'),(54,'版本控制','2026-06-10 14:17:16','2026-06-10 14:17:16'),(55,'效率','2026-06-10 14:17:16','2026-06-10 14:17:16'),(56,'Linux','2026-06-10 14:17:16','2026-06-10 14:17:16'),(57,'运维','2026-06-10 14:17:16','2026-06-10 14:17:16'),(58,'命令','2026-06-10 14:17:16','2026-06-10 14:17:16'),(59,'MySQL','2026-06-10 14:17:16','2026-06-10 14:17:16'),(60,'索引','2026-06-10 14:17:16','2026-06-10 14:17:16'),(61,'优化','2026-06-10 14:17:16','2026-06-10 14:17:16'),(62,'SQL','2026-06-10 14:17:16','2026-06-10 14:17:16');
/*!40000 ALTER TABLE `t_tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_talk`
--

DROP TABLE IF EXISTS `t_talk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_talk` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '说说id',
  `user_id` int NOT NULL COMMENT '用户id',
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '说说内容',
  `images` varchar(2500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图片',
  `is_top` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否置顶',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 1.公开 2.私密',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_talk`
--

LOCK TABLES `t_talk` WRITE;
/*!40000 ALTER TABLE `t_talk` DISABLE KEYS */;
INSERT INTO `t_talk` VALUES (68,1,'你邹叔叔要生气了','https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/talks/03609099b333823be7e2394487e10909.jpg',1,1,'2026-06-10 14:22:03','2026-06-10 14:25:30'),(69,1,'刚发现 Docker Compose 里 depends_on 的 condition: service_healthy 太好用了，再也不用在代码里写 time.sleep(10) 等 MySQL 就绪。',NULL,0,1,'2026-06-10 14:25:25','2026-06-10 14:25:25'),(70,1,'谁懂啊，debug 一上午发现是容器跑的是旧代码——docker cp 完忘了 restart。',NULL,0,1,'2026-06-10 14:25:40','2026-06-10 14:25:40'),(71,1,'Nginx location 优先级背了一百遍还是栽在 ^~ 和正则上面。以后长记性：location ^~ /admin/ 才是王道。',NULL,0,1,'2026-06-10 14:25:48','2026-06-10 14:25:48'),(72,1,'git reflog 救我狗命三次了。每次 git reset --hard 完发现找不回来，reflog 一查全在。',NULL,0,1,'2026-06-10 14:25:55','2026-06-10 14:25:55'),(73,1,'终于把博客部署到 ECS 上了，从配 Docker 到 Nginx 到 SSL 踩了十来个坑，改天写篇文章总结一下。',NULL,0,1,'2026-06-10 14:26:02','2026-06-10 14:26:02'),(74,1,'服务器内存 2G，跑 MySQL + Redis + FastAPI + Nginx，docker stats 一看还剩 200M —— 有点危险，打算加个 swap。',NULL,0,1,'2026-06-10 14:26:09','2026-06-10 14:26:09'),(75,1,'每次重构完代码最怕的不是 bug，而是\"之前能跑的功能现在还能跑吗\"——所以写测试真的很重要，但我真的懒得写。',NULL,0,1,'2026-06-10 14:26:16','2026-06-10 14:26:16'),(76,1,'邹叔叔开播了？真的假的？\n我靠，真开播了','https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/talks/03609099b333823be7e2394487e10909.jpg',0,1,'2026-06-10 14:34:23','2026-06-10 14:34:23');
/*!40000 ALTER TABLE `t_talk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_unique_view`
--

DROP TABLE IF EXISTS `t_unique_view`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_unique_view` (
  `id` int NOT NULL AUTO_INCREMENT,
  `views_count` int NOT NULL COMMENT '访问量',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1539 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_unique_view`
--

LOCK TABLES `t_unique_view` WRITE;
/*!40000 ALTER TABLE `t_unique_view` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_unique_view` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_user_auth`
--

DROP TABLE IF EXISTS `t_user_auth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user_auth` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_info_id` int NOT NULL COMMENT '用户信息id',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `login_type` tinyint(1) NOT NULL COMMENT '登录类型',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户登录ip',
  `ip_source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'ip来源',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `last_login_time` datetime DEFAULT NULL COMMENT '上次登录时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1015 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user_auth`
--

LOCK TABLES `t_user_auth` WRITE;
/*!40000 ALTER TABLE `t_user_auth` DISABLE KEYS */;
INSERT INTO `t_user_auth` VALUES (1,1,'admin@admin.com','$2a$10$/Z90STxVyGOIfNhTfvzbEuJ9t1yHjrkN6pBMRAqd5g5SdNIrdt5Da',1,'182.118.236.146','中国|河南省|洛阳市|联通','2022-08-19 21:43:46','2026-06-10 13:25:44','2026-06-10 13:25:44'),(1014,1024,'50891060@qq.com','$2b$12$/wlyS7w.wJmHgVBuo8d5TO5A6HNxSMXuad.V8ZEm/fnNkZT..ue0S',1,NULL,NULL,'2026-06-10 13:49:22','2026-06-10 15:10:17','2026-06-10 15:10:17');
/*!40000 ALTER TABLE `t_user_auth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_user_info`
--

DROP TABLE IF EXISTS `t_user_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user_info` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '邮箱号',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `avatar` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '用户头像',
  `intro` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户简介',
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '个人网站',
  `is_subscribe` tinyint(1) DEFAULT NULL COMMENT '是否订阅',
  `is_disable` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否禁用',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1025 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user_info`
--

LOCK TABLES `t_user_info` WRITE;
/*!40000 ALTER TABLE `t_user_info` DISABLE KEYS */;
INSERT INTO `t_user_info` VALUES (1,'admin@admin.com','邹凯鑫','https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/avatar/03609099b333823be7e2394487e10909.jpg','社会你邹少','https://www.lonelydesk.cn',0,0,'2022-08-19 21:42:04','2026-06-10 13:25:52'),(1024,'50891060@qq.com','男神邹凯鑫','https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/defaultAvatar.png','往里豪往里豪','',0,0,'2026-06-10 13:49:22','2026-06-10 13:49:52');
/*!40000 ALTER TABLE `t_user_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_user_role`
--

DROP TABLE IF EXISTS `t_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user_role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL COMMENT '用户id',
  `role_id` int DEFAULT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1033 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user_role`
--

LOCK TABLES `t_user_role` WRITE;
/*!40000 ALTER TABLE `t_user_role` DISABLE KEYS */;
INSERT INTO `t_user_role` VALUES (1,1,1),(1032,1024,2);
/*!40000 ALTER TABLE `t_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_website_config`
--

DROP TABLE IF EXISTS `t_website_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_website_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `config` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '配置信息',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_website_config`
--

LOCK TABLES `t_website_config` WRITE;
/*!40000 ALTER TABLE `t_website_config` DISABLE KEYS */;
INSERT INTO `t_website_config` VALUES (1,'{\"name\": \"Lee\", \"english_name\": \"ONE BLOG\", \"author\": \"\\u674e\\u98de\\u96c4\", \"author_introduction\": null, \"author_avatar\": \"https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/d6caf671f85c0dd769f0365e0ab44201.png\", \"author_intro\": \"\\u8c6a\\u60c5\\u5728\\u5929\", \"alipay_qr_code\": null, \"wechat_qr_code\": null, \"wei_xin_qr_code\": null, \"qq\": \"\", \"github\": \"https://github.com/Aurora-04s\", \"gitee\": \"https://gitee.com/Lee04\", \"wechat\": null, \"email\": null, \"is_reward\": 0, \"website_url\": null, \"tourist_avatar\": \"https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/684a0b38f399ce94c2eaa87741c41b7b.png\", \"bulletin\": null, \"create_time\": null, \"upload_mode\": null, \"multi_language\": 0, \"favicon\": \"https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/b83552a4f3fd085477585e2a82c97015.png\", \"logo\": \"https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/b83552a4f3fd085477585e2a82c97015.png\", \"notice\": \"\\u6837\\u5f0f\\u6765\\u81ea\\u4e8e\\uff1ahttps://github.com/auroral-ui/hexo-theme-aurora \\n\\u6a21\\u677f\\u6539\\u826f\\uff1ahttps://github.com/linhaojun857\", \"website_title\": null, \"website_create_time\": \"2026-06-09\", \"is_comment_review\": 0, \"gongan_beian_number\": null, \"beian_number\": \"\\u95fdICP\\u59072026018512\\u53f7-1\", \"twitter\": \"\", \"stackoverflow\": \"\", \"weibo\": \"\", \"csdn\": \"\", \"zhihu\": \"\", \"juejin\": \"\", \"is_email_notice\": 0, \"user_avatar\": \"https://lee04.oss-cn-hangzhou.aliyuncs.com/aurora/config/684a0b38f399ce94c2eaa87741c41b7b.png\"}','2022-07-24 12:05:33','2026-06-10 14:27:34');
/*!40000 ALTER TABLE `t_website_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'aurora'
--

--
-- Dumping routines for database 'aurora'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-11  2:23:16
