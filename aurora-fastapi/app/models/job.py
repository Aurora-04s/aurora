from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 定时任务表映射实体类，对应数据库中的 t_job 表
class Job(Base):
    __tablename__ = "t_job"

    id = Column(Integer, primary_key=True, autoincrement=True)
    job_name = Column(String(64), nullable=False)
    job_group = Column(String(64), nullable=False)
    invoke_target = Column(String(500), nullable=False)
    # Cron表达式（定时任务执行的时间规则）
    cron_expression = Column(String(255), nullable=True)
    # 执行策略：0-默认，1-立即执行，2-放弃执行
    misfire_policy = Column(Integer, default=3)
    # 是否允许并发执行：0-允许，1-禁止
    concurrent = Column(Integer, default=1)
    # 任务状态：1-正常，0-暂停
    status = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
    remark = Column(String(500), nullable=True)


# 定时任务日志表映射实体类，对应数据库中的 t_job_log 表
class JobLog(Base):
    __tablename__ = "t_job_log"

    id = Column(Integer, primary_key=True, autoincrement=True)
    job_id = Column(Integer, nullable=False)
    job_name = Column(String(64), nullable=False)
    job_group = Column(String(64), nullable=False)
    invoke_target = Column(String(500), nullable=False)
    job_message = Column(String(500), nullable=True)
    # 执行状态：0-成功，1-失败
    status = Column(Integer, default=0)
    exception_info = Column(String(2000), nullable=True)
    create_time = Column(DateTime, nullable=True)
    start_time = Column(DateTime, nullable=True)
    end_time = Column(DateTime, nullable=True)
