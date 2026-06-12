from typing import List, Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.article import Article, Category
from app.schemas.article import CategoryAdminDTO, CategoryDTO, CategoryOptionDTO
from app.schemas.common import ConditionVO, PageResultDTO
from app.core.exceptions import BizException
from app.core.constants import WEBSITE_CONFIG


class CategoryService:
    def __init__(self, db: Session, redis_svc=None):
        self.db = db
        self.redis = redis_svc

    def list_categories(self) -> List[CategoryDTO]:
        results = (
            self.db.query(
                Category.id,
                Category.category_name,
                func.count(Article.id).label("article_count"),
            )
            .outerjoin(Article, Article.category_id == Category.id)
            .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
            .group_by(Category.id)
            .all()
        )
        return [CategoryDTO(id=r.id, category_name=r.category_name, article_count=r.article_count) for r in results]

    def list_categories_admin(self, condition: ConditionVO) -> PageResultDTO[CategoryAdminDTO]:
        query = self.db.query(
            Category.id,
            Category.category_name,
            func.count(Article.id).label("article_count"),
            Category.create_time,
        ).outerjoin(Article, Article.category_id == Category.id)
        if condition.keywords:
            query = query.filter(Category.category_name.like(f"%{condition.keywords}%"))
        query = query.group_by(Category.id)
        total = query.count()
        results = query.offset((condition.current - 1) * condition.size).limit(condition.size).all()
        records = [
            CategoryAdminDTO(id=r.id, category_name=r.category_name, article_count=r.article_count, create_time=r.create_time)
            for r in results
        ]
        return PageResultDTO(records=records, count=total)

    def list_categories_by_search(self, condition: ConditionVO) -> List[CategoryOptionDTO]:
        query = self.db.query(Category)
        if condition.keywords:
            query = query.filter(Category.category_name.like(f"%{condition.keywords}%"))
        cats = query.order_by(Category.id.desc()).all()
        return [CategoryOptionDTO(id=c.id, category_name=c.category_name) for c in cats]

    def delete_categories(self, category_ids: List[int]):
        has_articles = self.db.query(Article).filter(Article.category_id.in_(category_ids)).first()
        if has_articles:
            raise BizException("分类下存在文章，无法删除")
        self.db.query(Category).filter(Category.id.in_(category_ids)).delete(synchronize_session=False)
        self.db.commit()

    def save_or_update_category(self, vo):
        if vo.id:
            cat = self.db.query(Category).filter(Category.id == vo.id).first()
            if not cat:
                raise BizException("分类不存在")
            cat.category_name = vo.category_name
        else:
            cat = Category(category_name=vo.category_name)
            self.db.add(cat)
        self.db.commit()
