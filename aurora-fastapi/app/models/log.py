from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 操作日志表映射实体类，对应数据库中的 t_operation_log 表
class OperationLog(Base):
    __tablename__ = "t_operation_log"

    id = Column(Integer, primary_key=True, autoincrement=True)
    opt_module = Column(String(20), nullable=False)
    opt_uri = Column(String(255), nullable=False)
    opt_type = Column(String(20), nullable=False)
    opt_method = Column(String(255), nullable=False)
    opt_desc = Column(String(255), nullable=False)
    request_method = Column(String(20), nullable=False)
    request_param = Column(Text, nullable=False)
    response_data = Column(Text, nullable=False)
    user_id = Column(Integer, nullable=False)
    nickname = Column(String(50), nullable=False)
    ip_address = Column(String(255), nullable=False)
    ip_source = Column(String(255), nullable=False)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 异常日志表映射实体类，对应数据库中的 t_exception_log 表
class ExceptionLog(Base):
    __tablename__ = "t_exception_log"

    id = Column(Integer, primary_key=True, autoincrement=True)
    opt_uri = Column(String(255), nullable=False)
    opt_method = Column(String(255), nullable=False)
    request_method = Column(String(255), nullable=True)
    request_param = Column(String(2000), nullable=True)
    opt_desc = Column(String(255), nullable=True)
    # 异常详情信息（异常堆栈信息）
    exception_info = Column(Text, nullable=True)
    ip_address = Column(String(255), nullable=True)
    ip_source = Column(String(255), nullable=True)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
