from fastapi import APIRouter, Depends, UploadFile, File
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db
from app.config.redis import get_redis_sync
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.schemas.user import (
    EmailVO,
    SubscribeVO,
    UserAdminDTO,
    UserAreaDTO,
    UserDisableVO,
    UserInfoDTO,
    UserInfoVO,
    UserOnlineDTO,
    UserRoleVO,
)
from app.services.user_service import UserAuthService, UserInfoService
from app.strategies.upload import get_upload_strategy

router = APIRouter(tags=["用户信息模块"])


def get_user_info_service(db: Session = Depends(get_db)) -> UserInfoService:
    return UserInfoService(db=db, upload_svc=get_upload_strategy())


def get_auth_service(db: Session = Depends(get_db)) -> UserAuthService:
    return UserAuthService(db=db, redis_svc=get_redis_sync())


# GET /users/info/{user_id} - 根据用户ID获取个人信息
@router.get("/users/info/{user_id}", response_model=ResultVO[UserInfoDTO])
async def get_user_info_by_id(
    user_id: int,
    service: UserInfoService = Depends(get_user_info_service),
):
    data = service.get_user_info_by_id(user_id)
    return ResultVO.ok(data) if data else ResultVO.fail("用户不存在")


# PUT /users/info - 用户修改个人信息
@router.put("/users/info", response_model=ResultVO)
async def update_user_info(
    vo: UserInfoVO,
    user_id: int = Depends(get_current_user_id),
    service: UserInfoService = Depends(get_user_info_service),
):
    service.update_user_info(vo, user_id)
    return ResultVO.ok()


# PUT /users/email - 用户绑定/修改邮箱
@router.put("/users/email", response_model=ResultVO)
async def bind_email(
    vo: EmailVO,
    user_id: int = Depends(get_current_user_id),
    service: UserInfoService = Depends(get_user_info_service),
):
    service.save_user_email(vo, user_id)
    return ResultVO.ok()


# PUT /users/subscribe - 用户订阅/取消订阅
@router.put("/users/subscribe", response_model=ResultVO)
async def update_subscribe(
    vo: SubscribeVO,
    service: UserInfoService = Depends(get_user_info_service),
):
    service.update_user_subscribe(vo)
    return ResultVO.ok()


# POST /users/avatar - 用户上传头像
@router.post("/users/avatar", response_model=ResultVO)
async def upload_avatar(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
    service: UserInfoService = Depends(get_user_info_service),
):
    url = service.update_user_avatar(file, user_id)
    return ResultVO.ok(data=url)


# PUT /admin/users/role - 管理员修改用户角色
@router.put("/admin/users/role", response_model=ResultVO)
async def update_user_role(
    vo: UserRoleVO,
    service: UserInfoService = Depends(get_user_info_service),
):
    service.update_user_role(vo)
    return ResultVO.ok()


# PUT /admin/users/disable - 管理员设置用户禁用/启用
@router.put("/admin/users/disable", response_model=ResultVO)
async def update_user_disable(
    vo: UserDisableVO,
    service: UserInfoService = Depends(get_user_info_service),
):
    service.update_user_disable(vo)
    return ResultVO.ok()


# GET /admin/users - 管理员分页查询用户列表
@router.get("/admin/users", response_model=ResultVO[PageResultDTO[UserAdminDTO]])
async def list_users(
    condition: ConditionVO = Depends(),
    service: UserAuthService = Depends(get_auth_service),
):
    return ResultVO.ok(service.list_users(condition))


# GET /admin/users/area - 获取用户地域分布数据
@router.get("/admin/users/area", response_model=ResultVO[list[UserAreaDTO]])
async def list_user_areas(
    condition: ConditionVO = Depends(),
    service: UserAuthService = Depends(get_auth_service),
):
    return ResultVO.ok(service.list_user_areas(condition))


# GET /admin/users/online - 获取在线用户列表
@router.get("/admin/users/online", response_model=ResultVO[PageResultDTO[UserOnlineDTO]])
async def list_online_users(
    condition: ConditionVO = Depends(),
    service: UserInfoService = Depends(get_user_info_service),
):
    return ResultVO.ok(service.list_online_users(condition))


# DELETE /admin/users/{user_info_id}/online - 强制下线用户
@router.delete("/admin/users/{user_info_id}/online", response_model=ResultVO)
async def remove_online_user(
    user_info_id: int,
    service: UserInfoService = Depends(get_user_info_service),
):
    service.remove_online_user(user_info_id)
    return ResultVO.ok()
