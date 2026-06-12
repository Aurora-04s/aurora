from typing import List

from sqlalchemy.orm import Session

from app.models.friend_link import FriendLink
from app.schemas.common import ConditionVO, PageResultDTO
from app.schemas.friend_link import FriendLinkAdminDTO, FriendLinkDTO, FriendLinkVO


class FriendLinkService:
    def __init__(self, db: Session):
        self.db = db

    def list_friend_links(self) -> List[FriendLinkDTO]:
        links = self.db.query(FriendLink).all()
        return [FriendLinkDTO(
            id=l.id,
            link_name=l.link_name,
            link_avatar=l.link_avatar,
            link_address=l.link_address,
            link_intro=l.link_intro,
        ) for l in links]

    def list_friend_links_admin(self, condition: ConditionVO) -> PageResultDTO[FriendLinkAdminDTO]:
        query = self.db.query(FriendLink)
        total = query.count()
        links = query.order_by(FriendLink.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = [FriendLinkAdminDTO(
            id=l.id,
            link_name=l.link_name,
            link_avatar=l.link_avatar,
            link_address=l.link_address,
            link_intro=l.link_intro,
            create_time=l.create_time,
        ) for l in links]
        return PageResultDTO(records=records, count=total)

    def save_or_update_friend_link(self, vo: FriendLinkVO):
        if vo.id:
            link = self.db.query(FriendLink).filter(FriendLink.id == vo.id).first()
            if not link:
                raise BizException("友链不存在")
            link.link_name = vo.link_name
            link.link_avatar = vo.link_avatar
            link.link_address = vo.link_address
            link.link_intro = vo.link_intro
        else:
            link = FriendLink(
                link_name=vo.link_name,
                link_avatar=vo.link_avatar,
                link_address=vo.link_address,
                link_intro=vo.link_intro,
            )
            self.db.add(link)
        self.db.commit()

    def delete_friend_links(self, ids: List[int]):
        self.db.query(FriendLink).filter(FriendLink.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()


from app.core.exceptions import BizException
