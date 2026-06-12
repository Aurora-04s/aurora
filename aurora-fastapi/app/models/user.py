from sqlalchemy import Column, Integer, String, DateTime
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 用户认证表映射实体类，对应数据库中的 t_user_auth 表
class UserAuth(Base):
    __tablename__ = "t_user_auth"

    id = Column(Integer, primary_key=True, autoincrement=True)
    user_info_id = Column(Integer, nullable=False)
    username = Column(String(50), nullable=False)
    password = Column(String(100), nullable=False)
    # 登录类型：1-邮箱登录
    login_type = Column(Integer, default=1)
    ip_address = Column(String(50), nullable=True)
    ip_source = Column(String(50), nullable=True)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
    last_login_time = Column(DateTime, nullable=True)


# 用户信息表映射实体类，对应数据库中的 t_user_info 表
class UserInfo(Base):
    __tablename__ = "t_user_info"

    id = Column(Integer, primary_key=True, autoincrement=True)
    email = Column(String(50), nullable=True)
    nickname = Column(String(50), nullable=False)
    avatar = Column(String(1024), nullable=False, server_default="")
    intro = Column(String(255), nullable=True)
    website = Column(String(255), nullable=True)
    # 是否订阅邮件通知：0-未订阅，1-已订阅
    is_subscribe = Column(Integer, default=0)
    # 是否禁用：0-正常，1-禁用
    is_disable = Column(Integer, nullable=False, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 用户-角色关联表映射实体类，对应数据库中的 t_user_role 表
class UserRole(Base):
    __tablename__ = "t_user_role"

    id = Column(Integer, primary_key=True, autoincrement=True)
    user_id = Column(Integer, nullable=True)
    role_id = Column(Integer, nullable=True)


# 角色表映射实体类，对应数据库中的 t_role 表
class Role(Base):
    __tablename__ = "t_role"

    id = Column(Integer, primary_key=True, autoincrement=True)
    role_name = Column(String(50), nullable=False)
    # 是否禁用：0-正常，1-禁用
    is_disable = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
