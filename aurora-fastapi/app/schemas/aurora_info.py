from typing import List, Optional

from pydantic import Field
from app.schemas.article import (
    ArticleStatisticsDTO,
    ArticleRankDTO,
    CategoryDTO,
    TagDTO,
)
from app.schemas.base import CamelModel
from app.schemas.user import UserAreaDTO


# 关于页面 DTO，用于存储"关于我"页面的内容
class AboutDTO(CamelModel):
    content: Optional[str] = None


# 网站配置 DTO，存储网站的各种配置信息
class WebsiteConfigDTO(CamelModel):
    name: Optional[str] = None
    english_name: Optional[str] = None
    author: Optional[str] = None
    author_introduction: Optional[str] = None
    author_avatar: Optional[str] = None
    author_intro: Optional[str] = None
    alipay_qr_code: Optional[str] = None
    wechat_qr_code: Optional[str] = None
    wei_xin_qr_code: Optional[str] = None
    qq: Optional[str] = None
    github: Optional[str] = None
    gitee: Optional[str] = None
    wechat: Optional[str] = None
    email: Optional[str] = None
    is_reward: Optional[int] = None
    website_url: Optional[str] = None
    tourist_avatar: Optional[str] = None
    bulletin: Optional[str] = None
    create_time: Optional[str] = None
    upload_mode: Optional[str] = None
    multi_language: Optional[int] = 0
    favicon: Optional[str] = None
    logo: Optional[str] = None
    notice: Optional[str] = None
    website_title: Optional[str] = None
    website_create_time: Optional[str] = None
    is_comment_review: Optional[int] = 0
    gongan_beian_number: Optional[str] = None
    beian_number: Optional[str] = None
    twitter: Optional[str] = None
    stackoverflow: Optional[str] = None
    weibo: Optional[str] = None
    csdn: Optional[str] = None
    zhihu: Optional[str] = None
    juejin: Optional[str] = None
    is_email_notice: Optional[int] = 0
    user_avatar: Optional[str] = None


# 前台首页信息 DTO，包含网站首页展示的汇总数据
class AuroraHomeInfoDTO(CamelModel):
    article_count: Optional[int] = 0
    category_count: Optional[int] = 0
    tag_count: Optional[int] = 0
    talk_count: Optional[int] = 0
    website_config: Optional[WebsiteConfigDTO] = None
    view_count: Optional[int] = 0


# 后台首页信息 DTO，包含后台仪表盘展示的统计和分析数据
class AuroraAdminInfoDTO(CamelModel):
    views_count: Optional[int] = 0
    message_count: Optional[int] = 0
    user_count: Optional[int] = 0
    article_count: Optional[int] = 0
    category_dtos: Optional[List[CategoryDTO]] = Field(default=None, serialization_alias="categoryDTOs")
    tag_dtos: Optional[List[TagDTO]] = Field(default=None, serialization_alias="tagDTOs")
    article_statistics: Optional[List[ArticleStatisticsDTO]] = Field(default=None, serialization_alias="articleStatisticsDTOs")
    unique_view_dtos: Optional[List["UniqueViewDTO"]] = Field(default=None, serialization_alias="uniqueViewDTOs")
    article_rank_dtos: Optional[List[ArticleRankDTO]] = Field(default=None, serialization_alias="articleRankDTOs")


# 独立访客统计 DTO，记录每天的 UV（Unique Visitor）数据
class UniqueViewDTO(CamelModel):
    day: Optional[str] = None
    views_count: Optional[int] = None


# 关于页面操作 VO（前端传入），用于保存/更新关于页面内容
class AboutVO(CamelModel):
    content: str


# 网站配置操作 VO（前端传入），用于保存/更新网站配置
class WebsiteConfigVO(CamelModel):
    name: Optional[str] = None
    english_name: Optional[str] = None
    author: Optional[str] = None
    author_introduction: Optional[str] = None
    author_avatar: Optional[str] = None
    author_intro: Optional[str] = None
    alipay_qr_code: Optional[str] = None
    wechat_qr_code: Optional[str] = None
    wei_xin_qr_code: Optional[str] = None
    qq: Optional[str] = None
    github: Optional[str] = None
    gitee: Optional[str] = None
    wechat: Optional[str] = None
    email: Optional[str] = None
    is_reward: Optional[int] = None
    website_url: Optional[str] = None
    tourist_avatar: Optional[str] = None
    bulletin: Optional[str] = None
    create_time: Optional[str] = None
    upload_mode: Optional[str] = None
    multi_language: Optional[int] = 0
    favicon: Optional[str] = None
    logo: Optional[str] = None
    notice: Optional[str] = None
    website_title: Optional[str] = None
    website_create_time: Optional[str] = None
    is_comment_review: Optional[int] = 0
    gongan_beian_number: Optional[str] = None
    beian_number: Optional[str] = None
    twitter: Optional[str] = None
    stackoverflow: Optional[str] = None
    weibo: Optional[str] = None
    csdn: Optional[str] = None
    zhihu: Optional[str] = None
    juejin: Optional[str] = None
    is_email_notice: Optional[int] = 0
    user_avatar: Optional[str] = None
