from sqlalchemy import Column, Integer, String, DateTime
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 友链表映射实体类，对应数据库中的 t_friend_link 表
class FriendLink(Base):
    __tablename__ = "t_friend_link"

    id = Column(Integer, primary_key=True, autoincrement=True)
    link_name = Column(String(20), nullable=False)
    link_avatar = Column(String(255), nullable=False)
    link_address = Column(String(50), nullable=False)
    link_intro = Column(String(100), nullable=False)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
