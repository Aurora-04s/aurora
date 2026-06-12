from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 关于我页面表映射实体类，对应数据库中的 t_about 表
class About(Base):
    __tablename__ = "t_about"

    id = Column(Integer, primary_key=True, autoincrement=True)
    content = Column(Text, nullable=True)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 网站配置表映射实体类，对应数据库中的 t_website_config 表
class WebsiteConfig(Base):
    __tablename__ = "t_website_config"

    id = Column(Integer, primary_key=True, autoincrement=True)
    # 网站配置内容（JSON格式存储各项配置）
    config = Column(String(2000), nullable=True)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 每日独立访客统计表映射实体类，对应数据库中的 t_unique_view 表
class UniqueView(Base):
    __tablename__ = "t_unique_view"

    id = Column(Integer, primary_key=True, autoincrement=True)
    views_count = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
