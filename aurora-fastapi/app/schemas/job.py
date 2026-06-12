from datetime import datetime
from typing import Optional

from app.schemas.base import CamelModel


# 定时任务 DTO，用于后台展示任务配置详情
class JobDTO(CamelModel):
    id: Optional[int] = None
    job_name: Optional[str] = None
    job_group: Optional[str] = None
    invoke_target: Optional[str] = None
    cron_expression: Optional[str] = None
    misfire_policy: Optional[int] = None
    concurrent: Optional[int] = None
    status: Optional[int] = None
    create_time: Optional[datetime] = None
    update_time: Optional[datetime] = None
    remark: Optional[str] = None
    next_valid_time: Optional[datetime] = None


# 定时任务日志 DTO，记录每次任务的执行情况
class JobLogDTO(CamelModel):
    id: Optional[int] = None
    job_id: Optional[int] = None
    job_name: Optional[str] = None
    job_group: Optional[str] = None
    invoke_target: Optional[str] = None
    job_message: Optional[str] = None
    status: Optional[int] = None
    exception_info: Optional[str] = None
    create_time: Optional[datetime] = None
    start_time: Optional[datetime] = None
    end_time: Optional[datetime] = None


# 定时任务操作 VO（前端传入），用于新增/编辑任务时接收表单数据
class JobVO(CamelModel):
    id: Optional[int] = None
    job_name: str
    job_group: Optional[str] = None
    invoke_target: str
    cron_expression: str
    misfire_policy: Optional[int] = 0
    concurrent: Optional[int] = 0
    status: Optional[int] = 1
    remark: Optional[str] = None


# 任务搜索 VO，用于按条件筛选任务
class JobSearchVO(CamelModel):
    job_name: Optional[str] = None
    job_group: Optional[str] = None
    status: Optional[int] = None


# 任务状态操作 VO，用于切换任务的暂停/恢复
class JobStatusVO(CamelModel):
    id: int
    status: int


# 任务执行操作 VO，用于手动触发一次任务
class JobRunVO(CamelModel):
    id: int
    job_group: str


# 任务日志搜索 VO，用于按条件筛选任务日志
class JobLogSearchVO(CamelModel):
    job_id: Optional[int] = None
    job_name: Optional[str] = None
    job_group: Optional[str] = None
    status: Optional[int] = None
    start_time: Optional[str] = None
    end_time: Optional[str] = None
