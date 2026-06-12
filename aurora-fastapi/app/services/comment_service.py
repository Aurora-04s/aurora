from typing import List, Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.article import Article
from app.models.comment import Comment
from sqlalchemy.orm import aliased

from app.models.user import UserInfo
from app.schemas.comment import (
    CommentAdminDTO,
    CommentCountDTO,
    CommentDTO,
    CommentVO,
    ReplyDTO,
)
from app.schemas.common import ConditionVO, PageResultDTO, ReviewVO


class CommentService:
    def __init__(self, db: Session):
        self.db = db

    def save_comment(self, vo: CommentVO, user_id: int):
        comment = Comment(
            user_id=user_id,
            reply_user_id=vo.reply_user_id,
            topic_id=vo.topic_id,
            comment_content=vo.comment_content,
            parent_id=vo.parent_id,
            type=vo.type,
        )
        self.db.add(comment)
        self.db.commit()

    def list_comments(self, vo: CommentVO, page: int = 1, size: int = 10) -> PageResultDTO[CommentDTO]:
        query = (
            self.db.query(Comment, UserInfo)
            .join(UserInfo, Comment.user_id == UserInfo.id)
            .filter(
                Comment.type == vo.type,
                Comment.is_review == 1,
                Comment.parent_id.is_(None),
            )
        )
        if vo.topic_id:
            query = query.filter(Comment.topic_id == vo.topic_id)
        total = query.count()
        results = query.order_by(Comment.id.desc()).offset((page - 1) * size).limit(size).all()
        records = []
        for c, u in results:
            comments = self.db.query(Comment).filter(Comment.parent_id == c.id, Comment.is_review == 1).count()
            dto = CommentDTO(
                id=c.id,
                user_id=c.user_id,
                nickname=u.nickname,
                avatar=u.avatar,
                website=u.website,
                comment_content=c.comment_content,
                create_time=c.create_time,
            )
            records.append(dto)
        return PageResultDTO(records=records, count=total)

    def list_replies_by_comment_id(self, comment_id: int) -> List[ReplyDTO]:
        replies = (
            self.db.query(Comment, UserInfo)
            .join(UserInfo, Comment.user_id == UserInfo.id)
            .filter(Comment.parent_id == comment_id, Comment.is_review == 1)
            .order_by(Comment.create_time.asc())
            .all()
        )
        result = []
        for c, u in replies:
            reply_user = self.db.query(UserInfo).filter(UserInfo.id == c.reply_user_id).first()
            result.append(ReplyDTO(
                id=c.id,
                user_id=c.user_id,
                nickname=u.nickname,
                avatar=u.avatar,
                website=u.website,
                reply_user_id=c.reply_user_id,
                reply_nickname=reply_user.nickname if reply_user else None,
                reply_website=reply_user.website if reply_user else None,
                parent_id=c.parent_id,
                comment_content=c.comment_content,
                create_time=c.create_time,
            ))
        return result

    def list_top_six_comments(self) -> List[CommentDTO]:
        results = (
            self.db.query(Comment, UserInfo)
            .join(UserInfo, Comment.user_id == UserInfo.id)
            .filter(Comment.is_review == 1)
            .order_by(Comment.id.desc())
            .limit(6)
            .all()
        )
        return [
            CommentDTO(
                id=c.id,
                user_id=c.user_id,
                nickname=u.nickname,
                avatar=u.avatar,
                website=u.website,
                comment_content=c.comment_content,
                create_time=c.create_time,
            )
            for c, u in results
        ]

    def list_comments_admin(self, condition: ConditionVO) -> PageResultDTO[CommentAdminDTO]:
        reply_user = aliased(UserInfo)
        query = (
            self.db.query(Comment, UserInfo, reply_user, Article)
            .outerjoin(UserInfo, Comment.user_id == UserInfo.id)
            .outerjoin(reply_user, Comment.reply_user_id == reply_user.id)
            .outerjoin(Article, Comment.topic_id == Article.id)
        )
        if condition.type is not None:
            query = query.filter(Comment.type == condition.type)
        if condition.is_review is not None:
            query = query.filter(Comment.is_review == condition.is_review)
        if condition.keywords:
            query = query.filter(UserInfo.nickname.like(f"%{condition.keywords}%"))
        total = query.count()
        results = query.order_by(Comment.id.desc()).offset((condition.current - 1) * condition.size).limit(condition.size).all()
        records = []
        for c, u, r, a in results:
            records.append(CommentAdminDTO(
                id=c.id,
                avatar=u.avatar if u else None,
                nickname=u.nickname if u else None,
                reply_nickname=r.nickname if r else None,
                article_title=a.article_title if a else None,
                comment_content=c.comment_content,
                type=c.type,
                create_time=c.create_time,
                is_review=c.is_review,
            ))
        return PageResultDTO(records=records, count=total)

    def update_comments_review(self, vo: ReviewVO):
        self.db.query(Comment).filter(Comment.id.in_(vo.ids)).update(
            {Comment.is_review: vo.is_review}, synchronize_session=False
        )
        self.db.commit()

    def delete_comments(self, ids: List[int]):
        self.db.query(Comment).filter(Comment.id.in_(ids)).delete(synchronize_session=False)
        self.db.query(Comment).filter(Comment.parent_id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()
