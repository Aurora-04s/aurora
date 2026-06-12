from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 后台角色管理 DTO，包含角色详情及其关联的资源/菜单权限
class RoleDTO(CamelModel):
    id: Optional[int] = None
    role_name: Optional[str] = None
    create_time: Optional[datetime] = None
    is_disable: Optional[int] = None
    resource_ids: Optional[List[int]] = None
    menu_ids: Optional[List[int]] = None


# 角色操作 VO（前端传入），用于新增/编辑角色时接收表单数据
class RoleVO(CamelModel):
    id: Optional[int] = None
    role_name: str
    resource_ids: Optional[List[int]] = None
    menu_ids: Optional[List[int]] = None
