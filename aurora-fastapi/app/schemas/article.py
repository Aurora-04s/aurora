from datetime import datetime
from typing import List, Optional
from app.schemas.base import CamelModel


# 前台展示的标签 DTO，用于文章列表中的标签信息
class TagDTO(CamelModel):
    id: Optional[int] = None
    tag_name: Optional[str] = None
    count: Optional[int] = None

# 后台管理的标签 DTO，包含更多管理需要的字段
class TagAdminDTO(CamelModel):
    id: Optional[int] = None
    tag_name: Optional[str] = None
    article_count: Optional[int] = None
    create_time: Optional[datetime] = None

# 前台展示的分类 DTO
class CategoryDTO(CamelModel):
    id: Optional[int] = None
    category_name: Optional[str] = None
    article_count: Optional[int] = None

# 后台管理的分类 DTO，包含更多管理需要的字段
class CategoryAdminDTO(CamelModel):
    id: Optional[int] = None
    category_name: Optional[str] = None
    article_count: Optional[int] = None
    create_time: Optional[datetime] = None

# 分类选项 DTO，用于下拉选择等场景
class CategoryOptionDTO(CamelModel):
    id: Optional[int] = None
    category_name: Optional[str] = None

# 前台文章卡片 DTO，用于文章列表卡片展示
class ArticleCardDTO(CamelModel):
    id: Optional[int] = None
    article_cover: Optional[str] = None
    article_title: Optional[str] = None
    article_content: Optional[str] = None
    is_top: Optional[int] = None
    is_featured: Optional[int] = None
    status: Optional[int] = None
    create_time: Optional[datetime] = None
    update_time: Optional[datetime] = None
    category_name: Optional[str] = None
    author: Optional[str] = None
    avatar: Optional[str] = None
    website: Optional[str] = None
    tags: Optional[List[TagDTO]] = None

# 前台文章详情 DTO，包含文章的完整信息
class ArticleDTO(CamelModel):
    id: Optional[int] = None
    article_cover: Optional[str] = None
    article_title: Optional[str] = None
    article_content: Optional[str] = None
    is_top: Optional[int] = None
    is_featured: Optional[int] = None
    type: Optional[int] = None
    original_url: Optional[str] = None
    create_time: Optional[datetime] = None
    update_time: Optional[datetime] = None
    category_name: Optional[str] = None
    author: Optional[str] = None
    avatar: Optional[str] = None
    website: Optional[str] = None
    tags: Optional[List[TagDTO]] = None
    view_count: Optional[int] = 0
    pre_article_card: Optional[ArticleCardDTO] = None
    next_article_card: Optional[ArticleCardDTO] = None

# 后台文章列表 DTO，用于后台文章管理列表展示
class ArticleAdminDTO(CamelModel):
    id: Optional[int] = None
    article_cover: Optional[str] = None
    article_title: Optional[str] = None
    is_top: Optional[int] = None
    is_featured: Optional[int] = None
    is_delete: Optional[int] = None
    # 1-公开，2-私密，3-草稿
    status: Optional[int] = None
    # 1-原创，2-转载，3-翻译
    type: Optional[int] = None
    create_time: Optional[datetime] = None
    category_name: Optional[str] = None
    tags: Optional[List[TagDTO]] = None
    views_count: Optional[int] = 0

# 后台文章编辑 DTO，用于文章编辑页面回显数据
class ArticleAdminViewDTO(CamelModel):
    id: Optional[int] = None
    user_id: Optional[int] = None
    category_id: Optional[int] = None
    article_cover: Optional[str] = None
    article_title: Optional[str] = None
    article_content: Optional[str] = None
    is_top: Optional[int] = None
    is_featured: Optional[int] = None
    # 1-公开，2-私密，3-草稿
    status: Optional[int] = None
    # 1-原创，2-转载，3-翻译
    type: Optional[int] = None
    original_url: Optional[str] = None
    # 私密文章访问密码
    password: Optional[str] = None
    category_name: Optional[str] = None
    tag_names: Optional[List[str]] = None
    create_time: Optional[datetime] = None
    update_time: Optional[datetime] = None

# 文章归档 DTO，按月份归档展示文章
class ArchiveDTO(CamelModel):
    # 归档月份（如"2024-01"）
    time: Optional[str] = None
    articles: Optional[List[ArticleCardDTO]] = None

# 文章搜索 DTO，用于 Elasticsearch 搜索返回的结构
class ArticleSearchDTO(CamelModel):
    id: Optional[int] = None
    article_title: Optional[str] = None
    article_content: Optional[str] = None

# 置顶和推荐文章组合 DTO，首页同时返回置顶和推荐两类文章
class TopAndFeaturedArticlesDTO(CamelModel):
    top_article: Optional[ArticleCardDTO] = None
    featured_articles: Optional[List[ArticleCardDTO]] = None

# 文章统计 DTO，用于后台文章发布统计图表
class ArticleStatisticsDTO(CamelModel):
    date: Optional[str] = None
    count: Optional[int] = None

# 文章排行 DTO，用于后台展示浏览量排行
class ArticleRankDTO(CamelModel):
    article_title: Optional[str] = None
    views_count: Optional[int] = None

# 文章操作 VO（前端传入），用于新增/编辑文章时接收表单数据
class ArticleVO(CamelModel):
    id: Optional[int] = None
    article_title: str
    article_content: str
    # 留空自动从正文截取
    article_abstract: Optional[str] = None
    article_cover: Optional[str] = None
    category_name: Optional[str] = None
    tag_names: Optional[List[str]] = None
    is_top: Optional[int] = 0
    is_featured: Optional[int] = 0
    # 1-公开，2-私密，3-草稿
    status: Optional[int] = 1
    # 1-原创，2-转载，3-翻译
    type: Optional[int] = 1
    original_url: Optional[str] = None
    password: Optional[str] = None


# 文章置顶/推荐操作 VO，用于修改文章的置顶和推荐状态
class ArticleTopFeaturedVO(CamelModel):
    id: int
    is_top: int
    is_featured: int


# 文章密码验证 VO，用于私密文章密码校验
class ArticlePasswordVO(CamelModel):
    article_id: int
    article_password: str


# 分类操作 VO，用于新增/编辑分类
class CategoryVO(CamelModel):
    id: Optional[int] = None
    category_name: str


# 标签操作 VO，用于新增/编辑标签
class TagVO(CamelModel):
    id: Optional[int] = None
    tag_name: str
