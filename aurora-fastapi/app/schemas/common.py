from typing import Any, Generic, List, Optional, TypeVar
from pydantic import BaseModel

from app.schemas.base import CamelModel

T = TypeVar("T")


# 统一前端响应结果 VO，包装返回给前端的数据格式
class ResultVO(BaseModel, Generic[T]):
    flag: bool = True
    code: int = 20000
    message: str = "操作成功"
    data: Optional[T] = None

    @classmethod
    def ok(cls, data: Any = None, message: str = "操作成功") -> "ResultVO":
        return cls(flag=True, code=20000, message=message, data=data)

    @classmethod
    def fail(cls, message: str = "操作失败", code: int = 51000) -> "ResultVO":
        return cls(flag=False, code=code, message=message, data=None)


# 分页查询结果 DTO，封装分页后的数据
class PageResultDTO(CamelModel, Generic[T]):
    records: List[T] = []
    count: int = 0

# 通用查询条件 VO，封装各种筛选参数
class ConditionVO(CamelModel):
    current: Optional[int] = 1
    size: Optional[int] = 10
    keywords: Optional[str] = None
    category_id: Optional[int] = None
    tag_id: Optional[int] = None
    album_id: Optional[int] = None
    login_type: Optional[int] = None
    type: Optional[int] = None
    status: Optional[int] = None
    is_delete: Optional[int] = None
    is_review: Optional[int] = None
    is_top: Optional[int] = None
    is_featured: Optional[int] = None


# 逻辑删除操作 VO，封装批量删除/恢复请求
class DeleteVO(CamelModel):
    ids: List[int]
    # 删除状态：0-正常，1-逻辑删除
    is_delete: int


# 审核操作 VO，封装批量审核请求
class ReviewVO(CamelModel):
    ids: List[int]
    # 审核状态：0-未审核，1-审核通过
    is_review: int
