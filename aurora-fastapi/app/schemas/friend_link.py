from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 前台友链 DTO，展示给用户的友情链接信息
class FriendLinkDTO(CamelModel):
    id: Optional[int] = None
    link_name: Optional[str] = None
    link_avatar: Optional[str] = None
    link_address: Optional[str] = None
    link_intro: Optional[str] = None


# 后台友链管理 DTO，包含更多管理字段
class FriendLinkAdminDTO(CamelModel):
    id: Optional[int] = None
    link_name: Optional[str] = None
    link_avatar: Optional[str] = None
    link_address: Optional[str] = None
    link_intro: Optional[str] = None
    create_time: Optional[datetime] = None


# 友链操作 VO（前端传入），用于新增或编辑友链
class FriendLinkVO(CamelModel):
    id: Optional[int] = None
    link_name: str
    link_avatar: str
    link_address: str
    link_intro: Optional[str] = None
