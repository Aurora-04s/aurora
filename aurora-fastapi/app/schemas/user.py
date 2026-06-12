from datetime import datetime
from typing import List, Optional
from pydantic import BaseModel, EmailStr

from app.schemas.base import CamelModel


# 前台用户信息 DTO，用于前端展示用户的基本信息
class UserInfoDTO(CamelModel):
    id: Optional[int] = None
    email: Optional[str] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    intro: Optional[str] = None
    website: Optional[str] = None
    is_subscribe: Optional[int] = None
    is_disable: Optional[int] = None
    create_time: Optional[datetime] = None
    update_time: Optional[datetime] = None
    token: Optional[str] = None


# 后台用户管理 DTO，包含登录信息、IP、角色等管理字段
class UserAdminDTO(CamelModel):
    id: Optional[int] = None
    user_info_id: Optional[int] = None
    avatar: Optional[str] = None
    nickname: Optional[str] = None
    login_type: Optional[int] = None
    ip_address: Optional[str] = None
    ip_source: Optional[str] = None
    create_time: Optional[datetime] = None
    last_login_time: Optional[datetime] = None
    is_disable: Optional[int] = None
    roles: Optional[List["UserRoleDTO"]] = None


# 用户角色 DTO，用于表示用户关联的角色基本信息
class UserRoleDTO(CamelModel):
    id: Optional[int] = None
    role_name: Optional[str] = None


# 在线用户 DTO，用于展示当前在线的用户信息
class UserOnlineDTO(CamelModel):
    id: Optional[int] = None
    nickname: Optional[str] = None
    avatar: Optional[str] = None
    ip_address: Optional[str] = None
    browser: Optional[str] = None
    os: Optional[str] = None
    last_login_time: Optional[datetime] = None


# 用户退出登录状态 DTO
class UserLogoutStatusDTO(CamelModel):
    status: Optional[bool] = None


# 用户地区分布 DTO，用于后台用户地域分布统计
class UserAreaDTO(CamelModel):
    name: Optional[str] = None
    value: Optional[int] = None


# 用户登录 VO（前端传入），接收登录表单
class UserVO(CamelModel):
    username: str
    password: str
    code: Optional[str] = None


# 用户信息修改 VO，接收用户修改个人资料的请求
class UserInfoVO(CamelModel):
    nickname: Optional[str] = None
    intro: Optional[str] = None
    website: Optional[str] = None


# 密码修改 VO，接收用户修改密码的请求
class PasswordVO(CamelModel):
    old_password: str
    new_password: str


# 邮箱绑定/验证 VO，接收邮箱验证请求
class EmailVO(CamelModel):
    email: str
    code: str


# 邮件订阅操作 VO，接收订阅/取消订阅请求
class SubscribeVO(CamelModel):
    user_id: Optional[int] = None
    is_subscribe: int


# 用户角色分配 VO，用于后台为用户分配角色
class UserRoleVO(CamelModel):
    user_info_id: int
    role_ids: List[int]


# 用户禁用/启用操作 VO，用于后台管理用户状态
class UserDisableVO(CamelModel):
    id: int
    is_disable: int

