## 项目简介

Aurora 是一个基于 **FastAPI + Vue.js** 构建的现代化个人博客系统，采用前后端分离架构，支持 Docker 一键部署。项目代码完全开源，适合作为个人博客、技术文档站点或学习全栈开发的参考项目。

前端来源GitHub：[https://github.com/anomalyco/aurora](https://github.com/anomalyco/aurora)

---

## 技术栈

### 后端
| 组件 | 技术选型 |
|------|----------|
| 框架 | FastAPI (Python 3.11) |
| ORM | SQLAlchemy 2.0 |
| 数据库 | MySQL 8.0 |
| 缓存 | Redis 7 |
| 对象存储 | 阿里云 OSS |
| OCR | 阿里云 OCR API |

### 前端
| 组件 | 技术选型 |
|------|----------|
| 前台 | Vue 2 + Element UI |
| 后台管理 | Vue 2 + Element UI |
| 构建工具 | Vue CLI + Webpack |

### 运维
| 组件 | 技术选型 |
|------|----------|
| 容器化 | Docker Compose |
| 反向代理 | Nginx |
| 云服务器 | 阿里云 ECS (CentOS) |
| SSL | 宝塔面板 Let's Encrypt |

---

## 核心功能

- **文章管理** — Markdown 编辑、分类、标签、归档、搜索
- **评论系统** — 访客评论 + 管理员回复，邮件通知
- **工具箱** — 集成文字识别（OCR）
- **相册管理** — 图片上传至阿里云 OSS，支持瀑布流展示
- **说说/动态** — 短内容发布，类似微博时间线
- **友链管理** — 友情链接申请与审核
- **站点统计** — Redis 实时计数访客、文章浏览量
- **响应式设计** — PC / 移动端自适应

---

## 项目结构

```
aurora/
├── aurora-fastapi/        # 后端 FastAPI 项目
│   └── app/
│       ├── api/           # API 路由
│       ├── models/        # SQLAlchemy 模型
│       ├── schemas/       # Pydantic 校验
│       ├── services/      # 业务逻辑
│       ├── config/        # 配置
│       └── core/          # 公共组件
├── aurora-vue/            # 前端 Vue 项目
│   ├── aurora-blog/       # 博客前台
│   └── aurora-admin/      # 管理后台
├── docker-compose.yml     # Docker 编排
├── .env                   # 环境配置
└── aurora.sql             # 数据库初始化脚本
```

---

## 快速开始

```bash
git clone https://github.com/anomalyco/aurora.git
cd aurora

# 编辑 .env 配置数据库、OSS 等

docker compose up -d
```

访问 `http://your-domain` 即可看到博客首页，`/admin` 进入管理后台。
