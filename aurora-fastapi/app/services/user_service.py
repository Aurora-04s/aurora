import json
import secrets
from datetime import datetime
from typing import List, Optional

import httpx
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.user import UserAuth, UserInfo, UserRole, Role
from app.schemas.common import ConditionVO, PageResultDTO
from app.schemas.user import (
    UserAdminDTO,
    UserAreaDTO,
    UserInfoDTO,
    UserLogoutStatusDTO,
    UserOnlineDTO,
    UserRoleDTO,
    UserVO,
    PasswordVO,
    UserRoleVO,
    UserDisableVO,
    EmailVO,
    SubscribeVO,
    UserInfoVO,
)
from app.core.exceptions import BizException
from app.core.constants import (
    BLOG_VIEWS_COUNT,
    USER_CODE_KEY,
    DEFAULT_NICKNAME,
    DEFAULT_AVATAR,
    LOGIN_USER,
    USER_AREA,
    VISITOR_AREA,
)
from app.core.security import hash_password, verify_password, create_token


class UserAuthService:
    def __init__(self, db: Session, redis_svc=None, mail_svc=None):
        self.db = db
        self.redis = redis_svc
        self.mail = mail_svc

    def send_code(self, username: str):
        if not self.redis:
            raise BizException("验证码服务不可用")
        code = "".join(secrets.choice("0123456789") for _ in range(6))
        self.redis.setex(f"{USER_CODE_KEY}{username}", 15 * 60, code)
        if self.mail:
            self.mail.send(username, "验证码", f"您的验证码是：{code}，15分钟内有效。")

    def register(self, vo: UserVO):
        if vo.code is None or vo.code == "":
            raise BizException("请输入验证码")
        if not self.redis:
            raise BizException("验证码服务不可用")
        stored_code = self.redis.get(f"{USER_CODE_KEY}{vo.username}")
        if not stored_code or stored_code != vo.code:
            raise BizException("验证码错误")
        self.redis.delete(f"{USER_CODE_KEY}{vo.username}")
        existing = self.db.query(UserAuth).filter(UserAuth.username == vo.username).first()
        if existing:
            raise BizException("用户名已存在")
        user_info = UserInfo(
            nickname=DEFAULT_NICKNAME,
            email=vo.username,
            avatar=DEFAULT_AVATAR,
            intro="",
            website="",
        )
        self.db.add(user_info)
        self.db.flush()
        user_auth = UserAuth(
            user_info_id=user_info.id,
            username=vo.username,
            password=hash_password(vo.password),
            login_type=1,
        )
        self.db.add(user_auth)
        user_role = UserRole(user_id=user_info.id, role_id=2)
        self.db.add(user_role)
        self.db.commit()

    def update_password(self, vo: UserVO):
        auth = self.db.query(UserAuth).filter(UserAuth.username == vo.username).first()
        if not auth:
            raise BizException("用户名不存在")
        auth.password = hash_password(vo.password)
        self.db.commit()

    def update_admin_password(self, vo: PasswordVO, user_id: int):
        auth = self.db.query(UserAuth).filter(UserAuth.user_info_id == user_id).first()
        if not auth or not verify_password(vo.old_password, auth.password):
            raise BizException("原密码错误")
        auth.password = hash_password(vo.new_password)
        self.db.commit()

    def list_users(self, condition: ConditionVO) -> PageResultDTO[UserAdminDTO]:
        query = self.db.query(UserAuth, UserInfo).join(UserInfo, UserAuth.user_info_id == UserInfo.id)
        if condition.keywords:
            query = query.filter(UserInfo.nickname.like(f"%{condition.keywords}%"))
        if condition.login_type is not None:
            query = query.filter(UserAuth.login_type == condition.login_type)
        total = query.count()
        results = query.order_by(UserAuth.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = []
        for auth, info in results:
            roles = self.db.query(Role).join(UserRole, Role.id == UserRole.role_id).filter(
                UserRole.user_id == info.id).all()
            records.append(UserAdminDTO(
                id=auth.id,
                user_info_id=auth.user_info_id,
                avatar=info.avatar,
                nickname=info.nickname,
                login_type=auth.login_type,
                ip_address=auth.ip_address,
                ip_source=auth.ip_source,
                create_time=auth.create_time,
                last_login_time=auth.last_login_time,
                is_disable=info.is_disable,
                roles=[UserRoleDTO(id=r.id, role_name=r.role_name) for r in roles],
            ))
        return PageResultDTO(records=records, count=total)

    def list_user_areas(self, condition: ConditionVO) -> List[UserAreaDTO]:
        if self.redis:
            key = VISITOR_AREA if condition.type == 2 else USER_AREA
            data = self.redis.hgetall(key)
            return [UserAreaDTO(name=k, value=int(v)) for k, v in data.items()]
        return []

    def logout(self) -> UserLogoutStatusDTO:
        return UserLogoutStatusDTO(status=True)


class UserInfoService:
    def __init__(self, db: Session, redis_svc=None, upload_svc=None):
        self.db = db
        self.redis = redis_svc
        self.upload = upload_svc

    def update_user_info(self, vo: UserInfoVO, user_id: int):
        info = self.db.query(UserInfo).filter(UserInfo.id == user_id).first()
        if info:
            if vo.nickname is not None:
                info.nickname = vo.nickname
            if vo.intro is not None:
                info.intro = vo.intro
            if vo.website is not None:
                info.website = vo.website
            self.db.commit()

    def update_user_avatar(self, file, user_id: int) -> str:
        url = self.upload.upload_file(file, "aurora/avatar/")
        info = self.db.query(UserInfo).filter(UserInfo.id == user_id).first()
        if info:
            info.avatar = url
            self.db.commit()
        return url

    def save_user_email(self, vo: EmailVO, user_id: int):
        info = self.db.query(UserInfo).filter(UserInfo.id == user_id).first()
        if info:
            info.email = vo.email
            self.db.commit()

    def update_user_subscribe(self, vo: SubscribeVO):
        info = self.db.query(UserInfo).filter(UserInfo.id == vo.user_id).first()
        if info:
            info.is_subscribe = vo.is_subscribe
            self.db.commit()

    def update_user_role(self, vo: UserRoleVO):
        self.db.query(UserRole).filter(UserRole.user_id == vo.user_info_id).delete(synchronize_session=False)
        for rid in vo.role_ids:
            self.db.add(UserRole(user_id=vo.user_info_id, role_id=rid))
        self.db.commit()

    def update_user_disable(self, vo: UserDisableVO):
        info = self.db.query(UserInfo).filter(UserInfo.id == vo.id).first()
        if info:
            info.is_disable = vo.is_disable
            self.db.commit()

    def list_online_users(self, condition: ConditionVO) -> PageResultDTO[UserOnlineDTO]:
        return PageResultDTO(records=[], count=0)

    def remove_online_user(self, user_info_id: int):
        pass

    def get_user_info_by_id(self, user_id: int) -> Optional[UserInfoDTO]:
        info = self.db.query(UserInfo).filter(UserInfo.id == user_id).first()
        if not info:
            return None
        return UserInfoDTO(
            id=info.id,
            email=info.email,
            nickname=info.nickname,
            avatar=info.avatar,
            intro=info.intro,
            website=info.website,
            is_subscribe=info.is_subscribe,
            is_disable=info.is_disable,
            create_time=info.create_time,
            update_time=info.update_time,
        )
