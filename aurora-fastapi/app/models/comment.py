from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 评论表映射实体类，对应数据库中的 t_comment 表
class Comment(Base):
    __tablename__ = "t_comment"

    id = Column(Integer, primary_key=True, autoincrement=True)
    user_id = Column(Integer, nullable=False)
    # 被回复的用户ID（回复某人时记录对方ID）
    reply_user_id = Column(Integer, nullable=True)
    # 主题ID（评论所属的文章/说说等的ID）
    topic_id = Column(Integer, nullable=True)
    comment_content = Column(Text, nullable=False)
    # 父评论ID（用于回复评论时的层级关联）
    parent_id = Column(Integer, nullable=True)
    # 评论类型：1-文章评论，2-说说评论
    type = Column(Integer, nullable=False)
    # 是否删除：0-未删除，1-已删除（逻辑删除）
    is_delete = Column(Integer, default=0)
    # 是否审核：0-未审核，1-已审核通过
    is_review = Column(Integer, default=1)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
