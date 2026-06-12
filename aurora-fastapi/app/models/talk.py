from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 说说表映射实体类，对应数据库中的 t_talk 表
class Talk(Base):
    __tablename__ = "t_talk"

    id = Column(Integer, primary_key=True, autoincrement=True)
    user_id = Column(Integer, nullable=False)
    content = Column(String(2000), nullable=False)
    # 说说配图，多个图片URL以逗号分隔存储
    images = Column(String(2500), nullable=True)
    # 是否置顶：0-不置顶，1-置顶
    is_top = Column(Integer, default=0)
    # 说说状态：1-公开，2-私密
    status = Column(Integer, default=1)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
