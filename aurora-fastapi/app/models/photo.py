from sqlalchemy import Column, Integer, String, DateTime
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 相册表映射实体类，对应数据库中的 t_photo_album 表
class PhotoAlbum(Base):
    __tablename__ = "t_photo_album"

    id = Column(Integer, primary_key=True, autoincrement=True)
    album_name = Column(String(20), nullable=False)
    album_desc = Column(String(50), nullable=True)
    album_cover = Column(String(255), nullable=False)
    # 是否删除：0-未删除，1-已删除（逻辑删除）
    is_delete = Column(Integer, default=0)
    # 相册状态：1-公开，2-私密
    status = Column(Integer, default=1)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 照片表映射实体类，对应数据库中的 t_photo 表
class Photo(Base):
    __tablename__ = "t_photo"

    id = Column(Integer, primary_key=True, autoincrement=True)
    album_id = Column(Integer, nullable=False)
    photo_name = Column(String(255), nullable=False)
    photo_desc = Column(String(50), nullable=True)
    photo_src = Column(String(255), nullable=False)
    # 是否删除：0-未删除，1-已删除（逻辑删除）
    is_delete = Column(Integer, default=0)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
