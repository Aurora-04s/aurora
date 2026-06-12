from sqlalchemy import Column, Integer, String, DateTime
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 菜单表映射实体类，对应数据库中的 t_menu 表
class Menu(Base):
    __tablename__ = "t_menu"

    id = Column(Integer, primary_key=True, autoincrement=True)
    name = Column(String(50), nullable=False)
    path = Column(String(50), nullable=False)
    component = Column(String(50), nullable=False)
    icon = Column(String(50), nullable=False)
    order_num = Column(Integer, nullable=False)
    # 父菜单ID（用于构建菜单树形结构）
    parent_id = Column(Integer, nullable=True)
    # 是否隐藏：0-显示，1-隐藏（在侧边栏不可见）
    is_hidden = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 角色-菜单关联表映射实体类，对应数据库中的 t_role_menu 表
class RoleMenu(Base):
    __tablename__ = "t_role_menu"

    id = Column(Integer, primary_key=True, autoincrement=True)
    role_id = Column(Integer, nullable=True)
    menu_id = Column(Integer, nullable=True)
