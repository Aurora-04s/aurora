from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 资源权限 DTO，以树形结构展示资源及其子资源
class ResourceDTO(CamelModel):
    id: Optional[int] = None
    resource_name: Optional[str] = None
    url: Optional[str] = None
    request_method: Optional[str] = None
    parent_id: Optional[int] = None
    is_anonymous: Optional[int] = None
    create_time: Optional[datetime] = None
    children: Optional[List["ResourceDTO"]] = None


# 资源角色 DTO，用于权限校验时获取资源对应的角色列表
class ResourceRoleDTO(CamelModel):
    id: Optional[int] = None
    url: Optional[str] = None
    request_method: Optional[str] = None
    role_list: Optional[List[str]] = None


# 资源操作 VO（前端传入），用于新增/编辑资源时接收表单数据
class ResourceVO(CamelModel):
    id: Optional[int] = None
    resource_name: str
    url: Optional[str] = None
    request_method: Optional[str] = None
    parent_id: Optional[int] = None
    is_anonymous: Optional[int] = 0
