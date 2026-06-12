from typing import List, Optional

from sqlalchemy.orm import Session

from app.models.job import Job, JobLog
from app.schemas.common import PageResultDTO
from app.schemas.job import (
    JobDTO,
    JobLogDTO,
    JobLogSearchVO,
    JobSearchVO,
    JobStatusVO,
    JobRunVO,
    JobVO,
)
from app.core.exceptions import BizException


class JobService:
    def __init__(self, db: Session):
        self.db = db

    def save_job(self, vo: JobVO):
        job = Job(
            job_name=vo.job_name,
            job_group=vo.job_group,
            invoke_target=vo.invoke_target,
            cron_expression=vo.cron_expression,
            misfire_policy=vo.misfire_policy or 0,
            concurrent=vo.concurrent or 0,
            status=vo.status or 1,
            remark=vo.remark,
        )
        self.db.add(job)
        self.db.commit()

    def update_job(self, vo: JobVO):
        job = self.db.query(Job).filter(Job.id == vo.id).first()
        if not job:
            raise BizException("任务不存在")
        job.job_name = vo.job_name
        job.job_group = vo.job_group
        job.invoke_target = vo.invoke_target
        job.cron_expression = vo.cron_expression
        job.misfire_policy = vo.misfire_policy
        job.concurrent = vo.concurrent
        job.status = vo.status
        job.remark = vo.remark
        self.db.commit()

    def delete_jobs(self, ids: List[int]):
        self.db.query(Job).filter(Job.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()

    def get_job_by_id(self, job_id: int) -> Optional[JobDTO]:
        job = self.db.query(Job).filter(Job.id == job_id).first()
        if not job:
            return None
        return JobDTO(
            id=job.id,
            job_name=job.job_name,
            job_group=job.job_group,
            invoke_target=job.invoke_target,
            cron_expression=job.cron_expression,
            misfire_policy=job.misfire_policy,
            concurrent=job.concurrent,
            status=job.status,
            create_time=job.create_time,
            update_time=job.update_time,
            remark=job.remark,
        )

    def list_jobs(self, search: JobSearchVO, page: int = 1, size: int = 10) -> PageResultDTO[JobDTO]:
        query = self.db.query(Job)
        if search.job_name:
            query = query.filter(Job.job_name.like(f"%{search.job_name}%"))
        if search.job_group:
            query = query.filter(Job.job_group == search.job_group)
        if search.status is not None:
            query = query.filter(Job.status == search.status)
        total = query.count()
        jobs = query.order_by(Job.status.desc()).offset((page - 1) * size).limit(size).all()
        records = [JobDTO(
            id=j.id,
            job_name=j.job_name,
            job_group=j.job_group,
            invoke_target=j.invoke_target,
            cron_expression=j.cron_expression,
            misfire_policy=j.misfire_policy,
            concurrent=j.concurrent,
            status=j.status,
            create_time=j.create_time,
            update_time=j.update_time,
            remark=j.remark,
        ) for j in jobs]
        return PageResultDTO(records=records, count=total)

    def update_job_status(self, vo: JobStatusVO):
        job = self.db.query(Job).filter(Job.id == vo.id).first()
        if job:
            job.status = vo.status
            self.db.commit()

    def run_job(self, vo: JobRunVO):
        pass

    def list_job_groups(self) -> List[str]:
        results = self.db.query(Job.job_group).distinct().all()
        return [r[0] for r in results if r[0]]


class JobLogService:
    def __init__(self, db: Session):
        self.db = db

    def list_job_logs(self, search: JobLogSearchVO, page: int = 1, size: int = 10) -> PageResultDTO[JobLogDTO]:
        query = self.db.query(JobLog)
        if search.job_name:
            query = query.filter(JobLog.job_name.like(f"%{search.job_name}%"))
        if search.job_group:
            query = query.filter(JobLog.job_group == search.job_group)
        if search.status is not None:
            query = query.filter(JobLog.status == search.status)
        total = query.count()
        logs = query.order_by(JobLog.create_time.desc()).offset((page - 1) * size).limit(size).all()
        records = [JobLogDTO(
            id=l.id,
            job_id=l.job_id,
            job_name=l.job_name,
            job_group=l.job_group,
            invoke_target=l.invoke_target,
            job_message=l.job_message,
            status=l.status,
            exception_info=l.exception_info,
            create_time=l.create_time,
            start_time=l.start_time,
            end_time=l.end_time,
        ) for l in logs]
        return PageResultDTO(records=records, count=total)

    def delete_job_logs(self, ids: List[int]):
        self.db.query(JobLog).filter(JobLog.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()

    def clean_job_logs(self):
        self.db.query(JobLog).delete(synchronize_session=False)
        self.db.commit()

    def list_job_log_groups(self) -> List[str]:
        results = self.db.query(JobLog.job_group).distinct().all()
        return [r[0] for r in results if r[0]]
