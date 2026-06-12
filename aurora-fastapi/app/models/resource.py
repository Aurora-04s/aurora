from sqlalchemy import Column, Integer, String, DateTime
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 资源（接口权限）表映射实体类，对应数据库中的 t_resource 表
class Resource(Base):
    __tablename__ = "t_resource"

    id = Column(Integer, primary_key=True, autoincrement=True)
    resource_name = Column(String(50), nullable=False)
    url = Column(String(255), nullable=True)
    request_method = Column(String(10), nullable=True)
    # 父资源ID（用于资源目录树结构）
    parent_id = Column(Integer, nullable=True)
    # 是否匿名访问：0-需要认证，1-允许匿名访问
    is_anonymous = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 角色-资源关联表映射实体类，对应数据库中的 t_role_resource 表
class RoleResource(Base):
    __tablename__ = "t_role_resource"

    id = Column(Integer, primary_key=True, autoincrement=True)
    role_id = Column(Integer, nullable=True)
    resource_id = Column(Integer, nullable=True)
