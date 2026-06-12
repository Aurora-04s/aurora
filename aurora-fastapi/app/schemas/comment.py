from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 前台展示的评论 DTO，包含评论者信息和回复列表
class CommentDTO(CamelModel):
    id: Optional[int] = None
    user_id: Optional[int] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    website: Optional[str] = None
    comment_content: Optional[str] = None
    create_time: Optional[datetime] = None
    reply_dtos: Optional[List["ReplyDTO"]] = None


# 回复 DTO，表示对某条评论的回复信息
class ReplyDTO(CamelModel):
    id: Optional[int] = None
    user_id: Optional[int] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    website: Optional[str] = None
    reply_user_id: Optional[int] = None
    reply_nickname: Optional[str] = None
    reply_website: Optional[str] = None
    parent_id: Optional[int] = None
    comment_content: Optional[str] = None
    create_time: Optional[datetime] = None


# 后台管理的评论 DTO，包含更多管理需要的字段
class CommentAdminDTO(CamelModel):
    id: Optional[int] = None
    avatar: Optional[str] = None
    nickname: Optional[str] = None
    reply_nickname: Optional[str] = None
    article_title: Optional[str] = None
    comment_content: Optional[str] = None
    type: Optional[int] = None
    create_time: Optional[datetime] = None
    is_review: Optional[int] = None


# 评论操作 VO（前端传入），用于提交评论时接收表单数据
class CommentVO(CamelModel):
    reply_user_id: Optional[int] = None
    topic_id: Optional[int] = None
    comment_content: str
    parent_id: Optional[int] = None
    type: int


# 评论数量 DTO，用于获取各主题下的评论数量
class CommentCountDTO(CamelModel):
    id: Optional[int] = None
    comment_count: Optional[int] = None
