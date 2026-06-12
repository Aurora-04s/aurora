import json
import traceback
from datetime import datetime, timedelta
from typing import Optional

from fastapi import Request
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.article import Article, Category, Tag
from app.models.comment import Comment
from app.models.user import UserInfo
from app.models.talk import Talk
from app.models.misc import About, WebsiteConfig
from app.models.log import OperationLog, ExceptionLog
from app.schemas.common import PageResultDTO, ResultVO
from app.schemas.article import ArticleRankDTO, ArticleStatisticsDTO, CategoryDTO, TagDTO
from app.schemas.aurora_info import (
    AboutDTO,
    AboutVO,
    AuroraAdminInfoDTO,
    AuroraHomeInfoDTO,
    UniqueViewDTO,
    WebsiteConfigDTO,
    WebsiteConfigVO,
)
from app.schemas.log import ExceptionLogDTO, OperationLogDTO
from app.core.constants import (
    ARTICLE_VIEWS_COUNT,
    BLOG_VIEWS_COUNT,
    VISITOR_AREA,
    WEBSITE_CONFIG,
    ABOUT,
    UNIQUE_VISITOR,
    UNKNOWN,
)
from app.core.utils import md5_hash, get_ip_address


class AuroraInfoService:
    def __init__(self, db: Session, redis_svc=None):
        self.db = db
        self.redis = redis_svc

    def report(self, ip_address: str, user_agent: str):
        if not self.redis:
            return
        import hashlib
        uuid_str = f"{ip_address}{user_agent}"
        md5 = hashlib.md5(uuid_str.encode()).hexdigest()
        if not self.redis.sismember(UNIQUE_VISITOR, md5):
            ip_source = self._get_ip_source(ip_address)
            if ip_source:
                province = self._get_ip_province(ip_source)
                self.redis.hincrby(VISITOR_AREA, province, 1)
            else:
                self.redis.hincrby(VISITOR_AREA, UNKNOWN, 1)
            self.redis.incr(BLOG_VIEWS_COUNT, 1)
            self.redis.sadd(UNIQUE_VISITOR, md5)
            self.redis.sadd(f"{UNIQUE_VISITOR}:{datetime.now().strftime('%Y-%m-%d')}", md5)

    def get_aurora_home_info(self) -> AuroraHomeInfoDTO:
        article_count = self.db.query(Article).filter(Article.is_delete == 0).count()
        category_count = self.db.query(Article).with_entities(Article.category_id).distinct().count()
        tag_count = 0
        talk_count = self.db.query(Talk).count()
        website_config = self.get_website_config()
        view_count = 0
        if self.redis:
            val = self.redis.get(BLOG_VIEWS_COUNT)
            view_count = int(val) if val else 0
        return AuroraHomeInfoDTO(
            article_count=article_count,
            category_count=category_count,
            tag_count=tag_count,
            talk_count=talk_count,
            website_config=website_config,
            view_count=view_count,
        )

    def get_aurora_admin_info(self) -> AuroraAdminInfoDTO:
        view_count = 0
        if self.redis:
            val = self.redis.get(BLOG_VIEWS_COUNT)
            view_count = int(val) if val else 0
        message_count = self.db.query(Comment).filter(Comment.type == 2).count()
        user_count = self.db.query(UserInfo).count()
        article_count = self.db.query(Article).filter(Article.is_delete == 0).count()

        category_dtos = []
        cat_rows = (
            self.db.query(Category.category_name, func.count(Article.id))
            .outerjoin(Article, Category.id == Article.category_id)
            .filter(Article.is_delete == 0)
            .group_by(Category.id)
            .all()
        )
        for name, cnt in cat_rows:
            category_dtos.append(CategoryDTO(category_name=name, article_count=cnt))

        tag_dtos = [TagDTO(id=t.id, tag_name=t.tag_name) for t in self.db.query(Tag).all()]

        stat_rows = (
            self.db.query(
                func.date_format(Article.create_time, "%Y-%m-%d").label("date"),
                func.count(1).label("count"),
            )
            .filter(Article.is_delete == 0)
            .group_by("date")
            .order_by("date")
            .all()
        )
        article_statistics = [ArticleStatisticsDTO(date=r.date, count=r.count) for r in stat_rows]

        unique_view_dtos = []
        if self.redis:
            for i in range(6, -1, -1):
                day = (datetime.now() - timedelta(days=i)).strftime("%Y-%m-%d")
                count = self.redis.scard(f"{UNIQUE_VISITOR}:{day}")
                unique_view_dtos.append(UniqueViewDTO(day=day, views_count=count))

        article_rank_dtos = []
        if self.redis:
            rank_data = self.redis.zrevrange(ARTICLE_VIEWS_COUNT, 0, 9, withscores=True)
            for aid, score in rank_data:
                art = self.db.query(Article).filter(Article.id == int(aid)).first()
                if art:
                    article_rank_dtos.append(
                        ArticleRankDTO(article_title=art.article_title, views_count=int(score))
                    )

        return AuroraAdminInfoDTO(
            views_count=view_count,
            message_count=message_count,
            user_count=user_count,
            article_count=article_count,
            category_dtos=category_dtos,
            tag_dtos=tag_dtos,
            article_statistics=article_statistics,
            unique_view_dtos=unique_view_dtos,
            article_rank_dtos=article_rank_dtos,
        )

    def update_website_config(self, vo: WebsiteConfigVO):
        config = self.db.query(WebsiteConfig).filter(WebsiteConfig.id == 1).first()
        if config:
            config.config = json.dumps(vo.model_dump())
        self.db.commit()
        if self.redis:
            self.redis.delete(WEBSITE_CONFIG)

    def get_website_config(self) -> Optional[WebsiteConfigDTO]:
        if self.redis:
            cached = self.redis.get(WEBSITE_CONFIG)
            if cached:
                return WebsiteConfigDTO(**json.loads(cached))
        config = self.db.query(WebsiteConfig).filter(WebsiteConfig.id == 1).first()
        if config and config.config:
            dto = WebsiteConfigDTO(**json.loads(config.config))
            if self.redis:
                self.redis.set(WEBSITE_CONFIG, config.config)
            return dto
        return WebsiteConfigDTO()

    def update_about(self, vo: AboutVO):
        about = self.db.query(About).filter(About.id == 1).first()
        if about:
            about.content = json.dumps(vo.model_dump())
        self.db.commit()
        if self.redis:
            self.redis.delete(ABOUT)

    def get_about(self) -> Optional[AboutDTO]:
        if self.redis:
            cached = self.redis.get(ABOUT)
            if cached:
                return AboutDTO(**json.loads(cached))
        about = self.db.query(About).filter(About.id == 1).first()
        if about and about.content:
            dto = AboutDTO(**json.loads(about.content))
            if self.redis:
                self.redis.set(ABOUT, about.content)
            return dto
        return AboutDTO()

    def _get_ip_source(self, ip: str) -> Optional[str]:
        if not ip or ip.startswith(("127.", "10.", "172.", "192.168.")):
            return None
        try:
            import httpx
            resp = httpx.get(f"http://ip-api.com/json/{ip}?lang=zh-CN", timeout=3)
            if resp.status_code == 200:
                data = resp.json()
                if data.get("status") == "success":
                    return f"{data.get('country', '')}|{data.get('regionName', '')}|{data.get('city', '')}"
        except Exception:
            pass
        return None

    def _get_ip_province(self, source: str) -> str:
        parts = source.split("|")
        if len(parts) > 2:
            name = parts[1]
            for suffix in ["省", "市"]:
                name = name.replace(suffix, "")
            return name
        return UNKNOWN


class OperationLogService:
    def __init__(self, db: Session):
        self.db = db

    def list_operation_logs(self, condition) -> PageResultDTO[OperationLogDTO]:
        query = self.db.query(OperationLog)
        if condition.keywords:
            query = query.filter(
                OperationLog.opt_module.contains(condition.keywords) |
                OperationLog.opt_desc.contains(condition.keywords) |
                OperationLog.opt_type.contains(condition.keywords) |
                OperationLog.nickname.contains(condition.keywords)
            )
        total = query.count()
        logs = query.order_by(OperationLog.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = [OperationLogDTO.model_validate(log) for log in logs]
        return PageResultDTO(records=records, count=total)

    def remove_by_ids(self, ids):
        self.db.query(OperationLog).filter(OperationLog.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()


class ExceptionLogService:
    def __init__(self, db: Session):
        self.db = db

    def save_exception_log(self, request: Request, exc: Exception):
        log = ExceptionLog(
            opt_uri=str(request.url.path),
            opt_method=f"{request.method} {request.url.path}",
            request_method=request.method,
            request_param=str(dict(request.query_params)),
            opt_desc=str(exc)[:255] if exc else "未知异常",
            exception_info=traceback.format_exc(),
            ip_address=get_ip_address(request),
            create_time=datetime.now(),
        )
        self.db.add(log)
        self.db.commit()

    def list_exception_logs(self, condition) -> PageResultDTO[ExceptionLogDTO]:
        query = self.db.query(ExceptionLog)
        if condition.keywords:
            query = query.filter(
                ExceptionLog.opt_uri.contains(condition.keywords) |
                ExceptionLog.opt_desc.contains(condition.keywords) |
                ExceptionLog.opt_method.contains(condition.keywords) |
                ExceptionLog.ip_address.contains(condition.keywords)
            )
        total = query.count()
        logs = query.order_by(ExceptionLog.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = [ExceptionLogDTO.model_validate(log) for log in logs]
        return PageResultDTO(records=records, count=total)

    def remove_by_ids(self, ids):
        self.db.query(ExceptionLog).filter(ExceptionLog.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()
