from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 后台菜单管理 DTO，以树形结构展示系统菜单及其子菜单
class MenuDTO(CamelModel):
    id: Optional[int] = None
    name: Optional[str] = None
    path: Optional[str] = None
    component: Optional[str] = None
    icon: Optional[str] = None
    order_num: Optional[int] = None
    parent_id: Optional[int] = None
    is_hidden: Optional[int] = None
    create_time: Optional[datetime] = None
    children: Optional[List["MenuDTO"]] = None


# 当前用户的菜单 DTO，用于构建前端侧边栏/导航栏
class UserMenuDTO(CamelModel):
    id: Optional[int] = None
    name: Optional[str] = None
    path: Optional[str] = None
    component: Optional[str] = None
    icon: Optional[str] = None
    order_num: Optional[int] = None
    parent_id: Optional[int] = None
    is_hidden: Optional[int] = None
    children: Optional[List["UserMenuDTO"]] = None


# 标签选项 DTO，用于下拉选择或树形选择组件
class LabelOptionDTO(CamelModel):
    id: Optional[int] = None
    label: Optional[str] = None
    children: Optional[List["LabelOptionDTO"]] = None


# 菜单操作 VO（前端传入），用于新增/编辑菜单时接收表单数据
class MenuVO(CamelModel):
    id: Optional[int] = None
    name: str
    icon: str
    path: str
    component: str
    order_num: int
    parent_id: Optional[int] = None
    is_hidden: Optional[int] = 0


# 菜单显示/隐藏操作 VO，用于切换菜单的可见状态
class IsHiddenVO(CamelModel):
    id: int
    is_hidden: int
