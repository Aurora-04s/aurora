from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db
from app.schemas.common import ConditionVO, ResultVO
from app.schemas.menu import IsHiddenVO, LabelOptionDTO, MenuDTO, MenuVO, UserMenuDTO
from app.services.menu_service import MenuService

router = APIRouter(tags=["菜单模块"])


def get_menu_service(db: Session = Depends(get_db)) -> MenuService:
    return MenuService(db=db)


# GET /admin/menus - 管理员查询菜单列表
@router.get("/admin/menus", response_model=ResultVO[List[MenuDTO]])
async def list_menus(
    condition: ConditionVO = Depends(),
    service: MenuService = Depends(get_menu_service),
):
    return ResultVO.ok(service.list_menus(condition))


# POST /admin/menus - 管理员新增或修改菜单
@router.post("/admin/menus", response_model=ResultVO)
async def save_or_update_menu(
    vo: MenuVO,
    service: MenuService = Depends(get_menu_service),
):
    service.save_or_update_menu(vo)
    return ResultVO.ok()


# PUT /admin/menus/isHidden - 管理员设置菜单隐藏状态
@router.put("/admin/menus/isHidden", response_model=ResultVO)
async def update_menu_is_hidden(
    vo: IsHiddenVO,
    service: MenuService = Depends(get_menu_service),
):
    service.update_menu_is_hidden(vo)
    return ResultVO.ok()


# DELETE /admin/menus/{menu_id} - 管理员删除菜单
@router.delete("/admin/menus/{menu_id}", response_model=ResultVO)
async def delete_menu(
    menu_id: int,
    service: MenuService = Depends(get_menu_service),
):
    service.delete_menu(menu_id)
    return ResultVO.ok()


# GET /admin/role/menus - 获取菜单选项列表（角色授权用）
@router.get("/admin/role/menus", response_model=ResultVO[List[LabelOptionDTO]])
async def list_menu_options(
    service: MenuService = Depends(get_menu_service),
):
    return ResultVO.ok(service.list_menu_options())


# GET /admin/user/menus - 获取当前用户可见菜单
@router.get("/admin/user/menus", response_model=ResultVO[List[UserMenuDTO]])
async def list_user_menus(
    user_id: int = Depends(get_current_user_id),
    service: MenuService = Depends(get_menu_service),
):
    return ResultVO.ok(service.list_user_menus(user_id))
