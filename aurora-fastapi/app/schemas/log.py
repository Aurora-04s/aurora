from datetime import datetime
from typing import Optional

from app.schemas.base import CamelModel


# 操作日志 DTO，记录用户在系统中的各种操作
class OperationLogDTO(CamelModel):
    id: Optional[int] = None
    opt_module: Optional[str] = None
    opt_uri: Optional[str] = None
    opt_type: Optional[str] = None
    opt_method: Optional[str] = None
    opt_desc: Optional[str] = None
    request_method: Optional[str] = None
    request_param: Optional[str] = None
    response_data: Optional[str] = None
    user_id: Optional[int] = None
    nickname: Optional[str] = None
    ip_address: Optional[str] = None
    ip_source: Optional[str] = None
    create_time: Optional[datetime] = None


# 异常日志 DTO，记录系统中发生的异常错误
class ExceptionLogDTO(CamelModel):
    id: Optional[int] = None
    opt_uri: Optional[str] = None
    opt_method: Optional[str] = None
    request_method: Optional[str] = None
    request_param: Optional[str] = None
    opt_desc: Optional[str] = None
    exception_info: Optional[str] = None
    ip_address: Optional[str] = None
    ip_source: Optional[str] = None
    create_time: Optional[datetime] = None
