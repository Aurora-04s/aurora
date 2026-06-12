from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.schemas.role import RoleDTO, RoleVO
from app.schemas.user import UserRoleDTO
from app.services.role_service import RoleService

router = APIRouter(tags=["角色模块"])


def get_role_service(db: Session = Depends(get_db)) -> RoleService:
    return RoleService(db=db)


# GET /admin/users/role - 获取所有用户角色列表
@router.get("/admin/users/role", response_model=ResultVO[List[UserRoleDTO]])
async def list_user_roles(service: RoleService = Depends(get_role_service)):
    return ResultVO.ok(service.list_user_roles())


# GET /admin/roles - 管理员分页查询角色列表
@router.get("/admin/roles", response_model=ResultVO[PageResultDTO[RoleDTO]])
async def list_roles(
    condition: ConditionVO = Depends(),
    service: RoleService = Depends(get_role_service),
):
    return ResultVO.ok(service.list_roles(condition))


# POST /admin/role - 管理员新增或修改角色
@router.post("/admin/role", response_model=ResultVO)
async def save_or_update_role(
    vo: RoleVO,
    service: RoleService = Depends(get_role_service),
):
    service.save_or_update_role(vo)
    return ResultVO.ok()


# DELETE /admin/roles - 管理员批量删除角色
@router.delete("/admin/roles", response_model=ResultVO)
async def delete_roles(
    role_ids: List[int],
    service: RoleService = Depends(get_role_service),
):
    service.delete_roles(role_ids)
    return ResultVO.ok()
