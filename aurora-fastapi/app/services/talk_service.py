from typing import List, Optional

from sqlalchemy.orm import Session

from app.models.talk import Talk
from app.models.user import UserInfo
from app.models.comment import Comment
from app.schemas.common import ConditionVO, PageResultDTO
from app.schemas.talk import TalkAdminDTO, TalkDTO, TalkVO
from app.core.enums import CommentTypeEnum


class TalkService:
    def __init__(self, db: Session):
        self.db = db

    @staticmethod
    def _images_to_str(images: Optional[List[str]]) -> Optional[str]:
        if images:
            return ','.join(images)
        return None

    @staticmethod
    def _str_to_images(images: Optional[str]) -> List[str]:
        if images:
            return images.split(',')
        return []

    def list_talks(self, page: int = 1, size: int = 10) -> PageResultDTO[TalkDTO]:
        query = self.db.query(Talk).filter(Talk.status == 1)
        total = query.count()
        talks = query.order_by(Talk.is_top.desc(), Talk.id.desc()).offset((page - 1) * size).limit(size).all()
        records = []
        for t in talks:
            user = self.db.query(UserInfo).filter(UserInfo.id == t.user_id).first()
            comment_count = self.db.query(Comment).filter(
                Comment.topic_id == t.id, Comment.type == CommentTypeEnum.TALK.value
            ).count()
            records.append(TalkDTO(
                id=t.id,
                nickname=user.nickname if user else None,
                avatar=user.avatar if user else None,
                talk_content=t.content,
                images=self._str_to_images(t.images),
                is_top=t.is_top,
                create_time=t.create_time,
                comment_count=comment_count,
            ))
        return PageResultDTO(records=records, count=total)

    def get_talk_by_id(self, talk_id: int) -> Optional[TalkDTO]:
        talk = self.db.query(Talk).filter(Talk.id == talk_id, Talk.status == 1).first()
        if not talk:
            return None
        user = self.db.query(UserInfo).filter(UserInfo.id == talk.user_id).first()
        comment_count = self.db.query(Comment).filter(
            Comment.topic_id == talk.id, Comment.type == CommentTypeEnum.TALK.value
        ).count()
        return TalkDTO(
            id=talk.id,
            nickname=user.nickname if user else None,
            avatar=user.avatar if user else None,
            talk_content=talk.content,
            images=self._str_to_images(talk.images),
            is_top=talk.is_top,
            create_time=talk.create_time,
            comment_count=comment_count,
        )

    def save_or_update_talk(self, vo: TalkVO, user_id: int):
        if vo.id:
            talk = self.db.query(Talk).filter(Talk.id == vo.id).first()
            if not talk:
                raise BizException("说说不存在")
            talk.content = vo.talk_content
            talk.images = self._images_to_str(vo.images)
            talk.is_top = vo.is_top
            talk.status = vo.status
        else:
            talk = Talk(
                user_id=user_id,
                content=vo.talk_content,
                images=self._images_to_str(vo.images),
                is_top=vo.is_top,
                status=vo.status,
            )
            self.db.add(talk)
        self.db.commit()

    def delete_talks(self, talk_ids: List[int]):
        self.db.query(Talk).filter(Talk.id.in_(talk_ids)).delete(synchronize_session=False)
        self.db.commit()

    def list_back_talks(self, condition: ConditionVO) -> PageResultDTO[TalkAdminDTO]:
        query = self.db.query(Talk)
        if condition.status is not None:
            query = query.filter(Talk.status == condition.status)
        total = query.count()
        talks = query.order_by(Talk.is_top.desc(), Talk.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = []
        for t in talks:
            user = self.db.query(UserInfo).filter(UserInfo.id == t.user_id).first()
            records.append(TalkAdminDTO(
                id=t.id,
                nickname=user.nickname if user else None,
                avatar=user.avatar if user else None,
                talk_content=t.content,
                images=self._str_to_images(t.images),
                is_top=t.is_top,
                status=t.status,
                create_time=t.create_time,
            ))
        return PageResultDTO(records=records, count=total)

    def get_back_talk_by_id(self, talk_id: int) -> Optional[TalkAdminDTO]:
        talk = self.db.query(Talk).filter(Talk.id == talk_id).first()
        if not talk:
            return None
        user = self.db.query(UserInfo).filter(UserInfo.id == talk.user_id).first()
        return TalkAdminDTO(
            id=talk.id,
            nickname=user.nickname if user else None,
            avatar=user.avatar if user else None,
            talk_content=talk.content,
            images=self._str_to_images(talk.images),
            is_top=talk.is_top,
            status=talk.status,
            create_time=talk.create_time,
        )


from typing import Optional
from app.core.exceptions import BizException
