from sqlalchemy import Column, Integer, String, DateTime, Text
from datetime import datetime
from sqlalchemy.sql import func
from app.config.database import Base


# 文章表映射实体类，对应数据库中的 t_article 表
class Article(Base):
    __tablename__ = "t_article"

    id = Column(Integer, primary_key=True, autoincrement=True)
    user_id = Column(Integer, nullable=False)
    category_id = Column(Integer, nullable=True)
    article_cover = Column(String(1024), nullable=True)
    article_title = Column(String(50), nullable=False)
    article_abstract = Column(String(500), nullable=True)
    article_content = Column(Text, nullable=False)
    # 是否置顶：0-不置顶，1-置顶
    is_top = Column(Integer, default=0)
    # 是否推荐：0-不推荐，1-推荐
    is_featured = Column(Integer, default=0)
    # 是否删除：0-未删除，1-已删除（逻辑删除）
    is_delete = Column(Integer, default=0)
    # 文章状态：1-公开，2-私密，3-草稿
    status = Column(Integer, default=1)
    # 文章类型：1-原创，2-转载，3-翻译
    type = Column(Integer, default=1)
    # 密码访问文章时需要的密码
    password = Column(String(255), nullable=True)
    # 转载文章的原始URL链接
    original_url = Column(String(255), nullable=True)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 文章-标签关联表映射实体类，对应数据库中的 t_article_tag 表
class ArticleTag(Base):
    __tablename__ = "t_article_tag"

    id = Column(Integer, primary_key=True, autoincrement=True)
    article_id = Column(Integer, nullable=False)
    tag_id = Column(Integer, nullable=False)


# 分类表映射实体类，对应数据库中的 t_category 表
class Category(Base):
    __tablename__ = "t_category"

    id = Column(Integer, primary_key=True, autoincrement=True)
    category_name = Column(String(20), nullable=False)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)


# 标签表映射实体类，对应数据库中的 t_tag 表
class Tag(Base):
    __tablename__ = "t_tag"

    id = Column(Integer, primary_key=True, autoincrement=True)
    tag_name = Column(String(20), nullable=False)
    create_time = Column(DateTime, default=datetime.now, server_default=func.now())
    update_time = Column(DateTime, default=datetime.now, server_default=func.now(), onupdate=datetime.now)
