from typing import List, Optional

from fastapi import UploadFile
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.article import Article, ArticleTag, Category, Tag
from app.models.user import UserInfo
from app.schemas.article import (
    ArticleAdminDTO,
    ArticleAdminViewDTO,
    ArticleCardDTO,
    ArticleDTO,
    ArticleSearchDTO,
    ArticleStatisticsDTO,
    ArticleVO,
    ArchiveDTO,
    TopAndFeaturedArticlesDTO,
)
from app.schemas.common import ConditionVO, PageResultDTO
from app.core.exceptions import BizException
from app.core.enums import ArticleStatusEnum, StatusCodeEnum
from app.core.constants import ARTICLE_VIEWS_COUNT, DEFAULT_AVATAR


class ArticleService:
    def __init__(self, db: Session, redis_svc=None, search_svc=None, upload_svc=None):
        self.db = db
        self.redis = redis_svc
        self.search = search_svc
        self.upload = upload_svc

    def list_top_and_featured(self) -> TopAndFeaturedArticlesDTO:
        articles = (
            self.db.query(Article)
            .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
            .order_by(Article.is_top.desc(), Article.is_featured.desc())
            .all()
        )
        result = TopAndFeaturedArticlesDTO()
        if not articles:
            return result
        top = articles[0] if articles else None
        featured = articles[1:5] if len(articles) > 1 else []
        result.top_article = self._to_card_dto(top) if top else None
        result.featured_articles = [self._to_card_dto(a) for a in featured]
        return result

    def list_articles(self, page: int = 1, size: int = 10) -> PageResultDTO[ArticleCardDTO]:
        query = self.db.query(Article).filter(
            Article.is_delete == 0,
            Article.status.in_([1, 2]),
        )
        total = query.count()
        articles = query.order_by(Article.id.desc()).offset((page - 1) * size).limit(size).all()
        records = [self._to_card_dto(a) for a in articles]
        return PageResultDTO(records=records, count=total)

    def list_articles_by_category(self, category_id: int, page: int = 1, size: int = 10) -> PageResultDTO[ArticleCardDTO]:
        query = self.db.query(Article).filter(
            Article.is_delete == 0,
            Article.status.in_([1, 2]),
            Article.category_id == category_id,
        )
        total = query.count()
        articles = query.order_by(Article.id.desc()).offset((page - 1) * size).limit(size).all()
        records = [self._to_card_dto(a) for a in articles]
        return PageResultDTO(records=records, count=total)

    def get_article_by_id(self, article_id: int, current_user_id: Optional[int] = None) -> Optional[ArticleDTO]:
        article = self.db.query(Article).filter(Article.id == article_id).first()
        if not article:
            return None
        if article.status == ArticleStatusEnum.SECRET.value:
            if current_user_id is None:
                raise BizException.from_enum(StatusCodeEnum.ARTICLE_ACCESS_FAIL)
            if self.redis:
                is_access = self.redis.sismember(f"article_access:{current_user_id}", article_id)
                if not is_access:
                    raise BizException.from_enum(StatusCodeEnum.ARTICLE_ACCESS_FAIL)
        self._update_views(article_id)
        dto = self._to_article_dto(article)
        pre = (
            self.db.query(Article)
            .filter(Article.id < article_id, Article.is_delete == 0, Article.status.in_([1, 2]))
            .order_by(Article.id.desc())
            .first()
        )
        nxt = (
            self.db.query(Article)
            .filter(Article.id > article_id, Article.is_delete == 0, Article.status.in_([1, 2]))
            .order_by(Article.id.asc())
            .first()
        )
        if not pre:
            pre = (
                self.db.query(Article)
                .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
                .order_by(Article.id.desc())
                .first()
            )
        if not nxt:
            nxt = (
                self.db.query(Article)
                .filter(Article.is_delete == 0, Article.status.in_([1, 2]))
                .order_by(Article.id.asc())
                .first()
            )
        dto.pre_article_card = self._to_card_dto(pre) if pre else None
        dto.next_article_card = self._to_card_dto(nxt) if nxt else None
        if self.redis:
            score = self.redis.zscore(ARTICLE_VIEWS_COUNT, article_id)
            dto.view_count = int(score) if score else 0
        return dto

    def access_article(self, article_id: int, password: str, user_id: int):
        article = self.db.query(Article).filter(Article.id == article_id).first()
        if not article:
            raise BizException("文章不存在")
        if article.password == password:
            if self.redis:
                self.redis.sadd(f"article_access:{user_id}", article_id)
        else:
            raise BizException("密码错误")

    def list_articles_by_tag(self, tag_id: int, page: int = 1, size: int = 10) -> PageResultDTO[ArticleCardDTO]:
        article_ids = [at.article_id for at in self.db.query(ArticleTag).filter(ArticleTag.tag_id == tag_id).all()]
        total = len(article_ids)
        query = self.db.query(Article).filter(
            Article.id.in_(article_ids),
            Article.is_delete == 0,
            Article.status.in_([1, 2]),
        )
        articles = query.order_by(Article.id.desc()).offset((page - 1) * size).limit(size).all()
        records = [self._to_card_dto(a) for a in articles]
        return PageResultDTO(records=records, count=total)

    def list_archives(self, page: int = 1, size: int = 10) -> PageResultDTO[ArchiveDTO]:
        query = self.db.query(Article).filter(
            Article.is_delete == 0,
            Article.status == 1,
        )
        total = query.count()
        articles = query.order_by(Article.create_time.desc()).offset((page - 1) * size).limit(size).all()
        grouped = {}
        for a in articles:
            key = a.create_time.strftime("%Y-%m") if a.create_time else "unknown"
            if key not in grouped:
                grouped[key] = []
            grouped[key].append(self._to_card_dto(a))
        archive_list = [ArchiveDTO(time=k, articles=v) for k, v in sorted(
            grouped.items(), key=lambda x: x[0], reverse=True)]
        return PageResultDTO(records=archive_list, count=total)

    def list_articles_admin(self, condition: ConditionVO) -> PageResultDTO[ArticleAdminDTO]:
        query = self.db.query(Article)
        if condition.is_delete is not None:
            query = query.filter(Article.is_delete == condition.is_delete)
        if condition.keywords:
            query = query.filter(Article.article_title.like(f"%{condition.keywords}%"))
        if condition.status is not None:
            query = query.filter(Article.status == condition.status)
        if condition.category_id is not None:
            query = query.filter(Article.category_id == condition.category_id)
        total = query.count()
        articles = query.order_by(Article.is_top.desc(), Article.is_featured.desc(), Article.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = []
        for a in articles:
            dto = self._to_admin_dto(a)
            if self.redis:
                score = self.redis.zscore(ARTICLE_VIEWS_COUNT, a.id)
                dto.views_count = int(score) if score else 0
            records.append(dto)
        return PageResultDTO(records=records, count=total)

    def save_or_update_article(self, vo: ArticleVO, user_id: int):
        category = None
        if vo.category_name:
            category = self.db.query(Category).filter(Category.category_name == vo.category_name).first()
            if not category and vo.status != ArticleStatusEnum.DRAFT.value:
                category = Category(category_name=vo.category_name)
                self.db.add(category)
                self.db.flush()

        if vo.id:
            article = self.db.query(Article).filter(Article.id == vo.id).first()
            if not article:
                raise BizException("文章不存在")
            for key, val in vo.model_dump(exclude={"id", "tag_names", "category_name"}, exclude_none=True).items():
                setattr(article, key, val)
            if category:
                article.category_id = category.id
            article.user_id = user_id
        else:
            article = Article(
                user_id=user_id,
                category_id=category.id if category else None,
                article_title=vo.article_title,
                article_content=vo.article_content,
                article_abstract=vo.article_abstract,
                article_cover=vo.article_cover,
                is_top=vo.is_top or 0,
                is_featured=vo.is_featured or 0,
                status=vo.status or 1,
                type=vo.type or 1,
                original_url=vo.original_url,
                password=vo.password,
            )
            self.db.add(article)
        self.db.flush()

        if vo.id:
            self.db.query(ArticleTag).filter(ArticleTag.article_id == vo.id).delete()
        if vo.tag_names:
            for tag_name in vo.tag_names:
                tag = self.db.query(Tag).filter(Tag.tag_name == tag_name).first()
                if not tag:
                    tag = Tag(tag_name=tag_name)
                    self.db.add(tag)
                    self.db.flush()
                self.db.add(ArticleTag(article_id=article.id, tag_id=tag.id))
        self.db.commit()

    def update_top_and_featured(self, article_id: int, is_top: int, is_featured: int):
        article = self.db.query(Article).filter(Article.id == article_id).first()
        if article:
            article.is_top = is_top
            article.is_featured = is_featured
            self.db.commit()

    def update_delete(self, ids: List[int], is_delete: int):
        self.db.query(Article).filter(Article.id.in_(ids)).update(
            {Article.is_delete: is_delete}, synchronize_session=False
        )
        self.db.commit()

    def delete_articles(self, article_ids: List[int]):
        self.db.query(ArticleTag).filter(ArticleTag.article_id.in_(article_ids)).delete(synchronize_session=False)
        self.db.query(Article).filter(Article.id.in_(article_ids)).delete(synchronize_session=False)
        self.db.commit()

    def get_article_by_id_admin(self, article_id: int) -> ArticleAdminViewDTO:
        article = self.db.query(Article).filter(Article.id == article_id).first()
        if not article:
            raise BizException("文章不存在")
        dto = ArticleAdminViewDTO(
            id=article.id,
            user_id=article.user_id,
            category_id=article.category_id,
            article_cover=article.article_cover,
            article_title=article.article_title,
            article_content=article.article_content,
            is_top=article.is_top,
            is_featured=article.is_featured,
            status=article.status,
            type=article.type,
            original_url=article.original_url,
            password=article.password,
            create_time=article.create_time,
            update_time=article.update_time,
        )
        if article.category_id:
            cat = self.db.query(Category).filter(Category.id == article.category_id).first()
            if cat:
                dto.category_name = cat.category_name
        tag_names = [t.tag_name for t in self.db.query(Tag).join(ArticleTag, Tag.id == ArticleTag.tag_id).filter(
            ArticleTag.article_id == article_id).all()]
        dto.tag_names = tag_names
        return dto

    def export_articles(self, article_ids: List[int]) -> List[str]:
        articles = self.db.query(Article).filter(Article.id.in_(article_ids)).all()
        urls = []
        for a in articles:
            content = a.article_content or ""
            filename = f"{a.article_title}.md"
            url = self.upload.upload_bytes(filename, content.encode(), "aurora/markdown/")
            urls.append(url)
        return urls

    def list_articles_by_search(self, keywords: str) -> List[ArticleSearchDTO]:
        if self.search:
            return self.search.search(keywords)
        articles = self.db.query(Article).filter(
            Article.is_delete == 0,
            Article.status.in_([1, 2]),
            Article.article_title.like(f"%{keywords}%"),
        ).all()
        return [ArticleSearchDTO(id=a.id, article_title=a.article_title, article_content=a.article_content[:200]) for a in articles]

    def list_article_statistics(self) -> List[ArticleStatisticsDTO]:
        results = (
            self.db.query(func.date_format(Article.create_time, "%Y-%m-%d").label("date"), func.count(1).label("count"))
            .group_by("date")
            .order_by(func.date_format(Article.create_time, "%Y-%m-%d").desc())
            .all()
        )
        return [ArticleStatisticsDTO(date=r.date, count=r.count) for r in results]

    def _update_views(self, article_id: int):
        if self.redis:
            self.redis.zincrby(ARTICLE_VIEWS_COUNT, 1, article_id)

    def _to_card_dto(self, article: Article) -> Optional[ArticleCardDTO]:
        if not article:
            return None
        category_name = None
        if article.category_id:
            cat = self.db.query(Category).filter(Category.id == article.category_id).first()
            category_name = cat.category_name if cat else None
        user_info = self.db.query(UserInfo).filter(UserInfo.id == article.user_id).first()
        tags = [TagDTO(tag_name=t.tag_name) for t in self.db.query(Tag).join(ArticleTag, Tag.id == ArticleTag.tag_id).filter(ArticleTag.article_id == article.id).all()]
        content = article.article_abstract or (article.article_content[:500] if article.article_content else "")
        return ArticleCardDTO(
            id=article.id,
            article_cover=article.article_cover,
            article_title=article.article_title,
            article_content=content,
            is_top=article.is_top,
            is_featured=article.is_featured,
            status=article.status,
            create_time=article.create_time,
            update_time=article.update_time,
            category_name=category_name,
            author=user_info.nickname if user_info else None,
            avatar=(user_info.avatar or DEFAULT_AVATAR) if user_info else DEFAULT_AVATAR,
            website=user_info.website if user_info else None,
            tags=tags,
        )

    def _to_article_dto(self, article: Article) -> Optional[ArticleDTO]:
        if not article:
            return None
        category_name = None
        if article.category_id:
            cat = self.db.query(Category).filter(Category.id == article.category_id).first()
            category_name = cat.category_name if cat else None
        user_info = self.db.query(UserInfo).filter(UserInfo.id == article.user_id).first()
        tags = [TagDTO(tag_name=t.tag_name) for t in self.db.query(Tag).join(ArticleTag, Tag.id == ArticleTag.tag_id).filter(ArticleTag.article_id == article.id).all()]
        return ArticleDTO(
            id=article.id,
            article_cover=article.article_cover,
            article_title=article.article_title,
            article_content=article.article_content,
            is_top=article.is_top,
            is_featured=article.is_featured,
            type=article.type,
            original_url=article.original_url,
            create_time=article.create_time,
            update_time=article.update_time,
            category_name=category_name,
            author=user_info.nickname if user_info else None,
            avatar=(user_info.avatar or DEFAULT_AVATAR) if user_info else DEFAULT_AVATAR,
            website=user_info.website if user_info else None,
            tags=tags,
        )

    def _to_admin_dto(self, article: Article) -> ArticleAdminDTO:
        category_name = None
        if article.category_id:
            cat = self.db.query(Category).filter(Category.id == article.category_id).first()
            category_name = cat.category_name if cat else None
        tags = [
            TagDTO(id=t.id, tag_name=t.tag_name)
            for t in self.db.query(Tag).join(ArticleTag, Tag.id == ArticleTag.tag_id).filter(ArticleTag.article_id == article.id).all()
        ]
        return ArticleAdminDTO(
            id=article.id,
            article_cover=article.article_cover,
            article_title=article.article_title,
            is_top=article.is_top,
            is_featured=article.is_featured,
            is_delete=article.is_delete,
            status=article.status,
            type=article.type,
            create_time=article.create_time,
            category_name=category_name,
            tags=tags,
        )

    def import_articles(self, file: UploadFile, user_id: int):
        content = file.file.read().decode("utf-8")
        filename = (file.filename or "untitled").rsplit(".", 1)[0]

        title = filename
        category_name = None
        tag_names = []

        if content.startswith("---"):
            parts = content.split("---", 2)
            if len(parts) >= 3:
                front = parts[1].strip()
                body = parts[2].strip()
                for line in front.split("\n"):
                    line = line.strip()
                    if line.startswith("title:"):
                        title = line[len("title:"):].strip().strip("\"'")
                    elif line.startswith("category:"):
                        category_name = line[len("category:"):].strip().strip("\"'")
                    elif line.startswith("tags:"):
                        raw = line[len("tags:"):].strip().strip("[]").strip("\"'")
                        tag_names = [t.strip().strip("\"'") for t in raw.split(",") if t.strip()]
                content = body

        abstract = content[:500].replace("\n", " ").strip() if content else ""

        vo = ArticleVO(
            article_title=title,
            article_content=content,
            article_abstract=abstract,
            category_name=category_name or "默认",
            tag_names=tag_names or None,
            status=1,
            type=1,
        )
        self.save_or_update_article(vo, user_id)


from app.schemas.article import TagDTO, TagAdminDTO
