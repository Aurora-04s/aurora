from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 前台说说 DTO，用于展示说说内容及相关信息
class TalkDTO(CamelModel):
    id: Optional[int] = None
    user_id: Optional[int] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    talk_content: Optional[str] = None
    images: Optional[List[str]] = None
    is_top: Optional[int] = None
    status: Optional[int] = None
    create_time: Optional[datetime] = None
    comment_count: Optional[int] = 0


# 后台管理说说 DTO，包含更多管理字段
class TalkAdminDTO(CamelModel):
    id: Optional[int] = None
    user_id: Optional[int] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    talk_content: Optional[str] = None
    images: Optional[List[str]] = None
    is_top: Optional[int] = None
    status: Optional[int] = None
    create_time: Optional[datetime] = None


# 说说操作 VO（前端传入），用于新增或编辑说说
class TalkVO(CamelModel):
    id: Optional[int] = None
    talk_content: str
    images: Optional[List[str]] = None
    is_top: Optional[int] = 0
    status: Optional[int] = 1
