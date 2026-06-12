from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db, get_pagination
from app.schemas.common import PageResultDTO, ResultVO
from app.schemas.job import (
    JobDTO,
    JobLogDTO,
    JobLogSearchVO,
    JobRunVO,
    JobSearchVO,
    JobStatusVO,
    JobVO,
)
from app.services.job_service import JobLogService, JobService

router = APIRouter(tags=["定时任务模块"])


def get_job_service(db: Session = Depends(get_db)) -> JobService:
    return JobService(db=db)


def get_job_log_service(db: Session = Depends(get_db)) -> JobLogService:
    return JobLogService(db=db)


# POST /admin/jobs - 管理员新增定时任务
@router.post("/admin/jobs", response_model=ResultVO)
async def save_job(
    vo: JobVO,
    service: JobService = Depends(get_job_service),
):
    service.save_job(vo)
    return ResultVO.ok()


# PUT /admin/jobs - 管理员修改定时任务
@router.put("/admin/jobs", response_model=ResultVO)
async def update_job(
    vo: JobVO,
    service: JobService = Depends(get_job_service),
):
    service.update_job(vo)
    return ResultVO.ok()


# DELETE /admin/jobs - 管理员批量删除定时任务
@router.delete("/admin/jobs", response_model=ResultVO)
async def delete_jobs(
    job_ids: List[int],
    service: JobService = Depends(get_job_service),
):
    service.delete_jobs(job_ids)
    return ResultVO.ok()


# GET /admin/jobs/jobGroups - 获取所有任务分组列表（必须在 {job_id} 前面）
@router.get("/admin/jobs/jobGroups", response_model=ResultVO[List[str]])
async def list_job_groups(
    service: JobService = Depends(get_job_service),
):
    return ResultVO.ok(service.list_job_groups())


# GET /admin/jobs/{job_id} - 管理员获取定时任务详情
@router.get("/admin/jobs/{job_id}", response_model=ResultVO[JobDTO])
async def get_job_by_id(
    job_id: int,
    service: JobService = Depends(get_job_service),
):
    data = service.get_job_by_id(job_id)
    return ResultVO.ok(data) if data else ResultVO.fail("任务不存在")


# GET /admin/jobs - 管理员分页查询定时任务列表
@router.get("/admin/jobs", response_model=ResultVO[PageResultDTO[JobDTO]])
async def list_jobs(
    search: JobSearchVO = Depends(),
    page: tuple = Depends(get_pagination),
    service: JobService = Depends(get_job_service),
):
    return ResultVO.ok(service.list_jobs(search, page[0], page[1]))


# PUT /admin/jobs/status - 管理员修改任务状态
@router.put("/admin/jobs/status", response_model=ResultVO)
async def update_job_status(
    vo: JobStatusVO,
    service: JobService = Depends(get_job_service),
):
    service.update_job_status(vo)
    return ResultVO.ok()


# PUT /admin/jobs/run - 管理员手动执行任务
@router.put("/admin/jobs/run", response_model=ResultVO)
async def run_job(
    vo: JobRunVO,
    service: JobService = Depends(get_job_service),
):
    service.run_job(vo)
    return ResultVO.ok()


# GET /admin/jobLogs/jobGroups - 获取任务日志分组列表（必须在 /admin/jobLogs 之前）
@router.get("/admin/jobLogs/jobGroups", response_model=ResultVO)
async def list_job_log_groups(
    service: JobLogService = Depends(get_job_log_service),
):
    return ResultVO.ok(service.list_job_log_groups())


# GET /admin/jobLogs - 管理员分页查询任务执行日志
@router.get("/admin/jobLogs", response_model=ResultVO[PageResultDTO[JobLogDTO]])
async def list_job_logs(
    search: JobLogSearchVO = Depends(),
    page: tuple = Depends(get_pagination),
    service: JobLogService = Depends(get_job_log_service),
):
    return ResultVO.ok(service.list_job_logs(search, page[0], page[1]))


# DELETE /admin/jobLogs/clean - 管理员清空所有任务日志（必须在 /admin/jobLogs 之前）
@router.delete("/admin/jobLogs/clean", response_model=ResultVO)
async def clean_job_logs(
    service: JobLogService = Depends(get_job_log_service),
):
    service.clean_job_logs()
    return ResultVO.ok()


# DELETE /admin/jobLogs - 管理员批量删除任务日志
@router.delete("/admin/jobLogs", response_model=ResultVO)
async def delete_job_logs(
    ids: List[int],
    service: JobLogService = Depends(get_job_log_service),
):
    service.delete_job_logs(ids)
    return ResultVO.ok()
