from typing import List, Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.article import Article, ArticleTag, Tag
from app.schemas.article import TagAdminDTO, TagDTO, TagVO
from app.schemas.common import ConditionVO, PageResultDTO
from app.core.exceptions import BizException


class TagService:
    def __init__(self, db: Session):
        self.db = db

    def list_tags(self) -> List[TagDTO]:
        results = (
            self.db.query(Tag.id, Tag.tag_name, func.count(ArticleTag.article_id).label("count"))
            .outerjoin(ArticleTag, Tag.id == ArticleTag.tag_id)
            .outerjoin(Article, Article.id == ArticleTag.article_id)
            .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
            .group_by(Tag.id)
            .all()
        )
        return [TagDTO(id=r.id, tag_name=r.tag_name, count=r.count) for r in results]

    def list_top_ten_tags(self) -> List[TagDTO]:
        results = (
            self.db.query(Tag.id, Tag.tag_name, func.count(ArticleTag.article_id).label("count"))
            .outerjoin(ArticleTag, Tag.id == ArticleTag.tag_id)
            .outerjoin(Article, Article.id == ArticleTag.article_id)
            .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
            .group_by(Tag.id)
            .limit(10)
            .all()
        )
        return [TagDTO(id=r.id, tag_name=r.tag_name, count=r.count) for r in results]

    def list_tags_admin(self, condition: ConditionVO) -> PageResultDTO[TagAdminDTO]:
        query = (
            self.db.query(Tag.id, Tag.tag_name, func.count(ArticleTag.article_id).label("article_count"), Tag.create_time)
            .outerjoin(ArticleTag, Tag.id == ArticleTag.tag_id)
            .group_by(Tag.id)
        )
        if condition.keywords:
            query = query.filter(Tag.tag_name.like(f"%{condition.keywords}%"))
        total = query.count()
        results = query.offset((condition.current - 1) * condition.size).limit(condition.size).all()
        records = [
            TagAdminDTO(id=r.id, tag_name=r.tag_name, article_count=r.article_count, create_time=r.create_time)
            for r in results
        ]
        return PageResultDTO(records=records, count=total)

    def list_tags_admin_by_search(self, condition: ConditionVO) -> List[TagAdminDTO]:
        query = self.db.query(Tag)
        if condition.keywords:
            query = query.filter(Tag.tag_name.like(f"%{condition.keywords}%"))
        tags = query.all()
        return [TagAdminDTO(id=t.id, tag_name=t.tag_name) for t in tags]

    def save_or_update_tag(self, vo: TagVO):
        if vo.id:
            tag = self.db.query(Tag).filter(Tag.id == vo.id).first()
            if not tag:
                raise BizException("标签不存在")
            tag.tag_name = vo.tag_name
        else:
            tag = Tag(tag_name=vo.tag_name)
            self.db.add(tag)
        self.db.commit()

    def delete_tag(self, tag_ids: List[int]):
        self.db.query(ArticleTag).filter(ArticleTag.tag_id.in_(tag_ids)).delete(synchronize_session=False)
        self.db.query(Tag).filter(Tag.id.in_(tag_ids)).delete(synchronize_session=False)
        self.db.commit()
