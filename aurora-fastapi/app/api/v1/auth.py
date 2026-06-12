from datetime import datetime

from fastapi import APIRouter, Depends, Request
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db
from app.config.redis import redis_client, get_redis_sync
from app.config.settings import settings
from app.services.mail_service import get_mail_service
from app.schemas.common import ResultVO
from app.schemas.user import (
    PasswordVO,
    UserInfoDTO,
    UserLogoutStatusDTO,
    UserVO,
)
from app.core.constants import LOGIN_USER
from app.core.security import create_token, verify_password, hash_password
from app.core.exceptions import BizException
from app.models.user import UserAuth, UserInfo, UserRole
from app.services.user_service import UserAuthService

router = APIRouter(tags=["用户认证模块"])


def get_auth_service(db: Session = Depends(get_db)) -> UserAuthService:
    return UserAuthService(db=db, redis_svc=get_redis_sync(), mail_svc=get_mail_service())


# POST /users/login - 用户登录
@router.post("/users/login", response_model=ResultVO[UserInfoDTO])
async def login(
    request: Request,
    db: Session = Depends(get_db),
):
    body = await request.json()
    username = body.get("username", "")
    password = body.get("password", "")

    auth = db.query(UserAuth).filter(UserAuth.username == username).first()
    if not auth or not verify_password(password, auth.password or ""):
        return ResultVO.fail("用户名或密码错误")
    info = db.query(UserInfo).filter(UserInfo.id == auth.user_info_id).first()
    if not info:
        return ResultVO.fail("用户信息不存在")
    if info.is_disable == 1:
        return ResultVO.fail("账号已被禁用")
    user_id = auth.user_info_id
    token = create_token(user_id)
    await redis_client.setex(f"{LOGIN_USER}:{user_id}", settings.JWT_EXPIRE_DAYS * 86400, token)
    auth.last_login_time = datetime.now()
    db.commit()
    dto = UserInfoDTO(
        id=info.id,
        email=info.email,
        nickname=info.nickname,
        avatar=info.avatar,
        intro=info.intro,
        website=info.website,
        is_subscribe=info.is_subscribe,
        is_disable=info.is_disable,
        token=token,
    )
    return ResultVO.ok(dto)


# GET /users/code - 发送验证码
@router.get("/users/code", response_model=ResultVO)
async def send_code(
    username: str,
    service: UserAuthService = Depends(get_auth_service),
):
    service.send_code(username)
    return ResultVO.ok()


# POST /users/register - 用户注册
@router.post("/users/register", response_model=ResultVO)
async def register(
    vo: UserVO,
    service: UserAuthService = Depends(get_auth_service),
):
    service.register(vo)
    return ResultVO.ok()


# PUT /users/password - 重置密码
@router.put("/users/password", response_model=ResultVO)
async def update_password(
    vo: UserVO,
    service: UserAuthService = Depends(get_auth_service),
):
    service.update_password(vo)
    return ResultVO.ok()


# PUT /admin/users/password - 管理员修改密码
@router.put("/admin/users/password", response_model=ResultVO)
async def update_admin_password(
    vo: PasswordVO,
    user_id: int = Depends(get_current_user_id),
    service: UserAuthService = Depends(get_auth_service),
):
    service.update_admin_password(vo, user_id)
    return ResultVO.ok()


# POST /users/logout - 用户登出
@router.post("/users/logout", response_model=ResultVO[UserLogoutStatusDTO])
async def logout(
    user_id: int = Depends(get_current_user_id),
):
    if user_id:
        await redis_client.delete(f"{LOGIN_USER}:{user_id}")
    return ResultVO.ok(UserLogoutStatusDTO(status=True))

