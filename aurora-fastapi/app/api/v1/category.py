from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.article import CategoryAdminDTO, CategoryDTO, CategoryOptionDTO, CategoryVO
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.services.category_service import CategoryService

router = APIRouter(tags=["分类模块"])


def get_category_service(db: Session = Depends(get_db)) -> CategoryService:
    return CategoryService(db=db)


# GET /categories/all - 获取全部分类列表
@router.get("/categories/all", response_model=ResultVO[List[CategoryDTO]])
async def list_categories(service: CategoryService = Depends(get_category_service)):
    return ResultVO.ok(service.list_categories())


# GET /admin/categories - 管理员分页查询分类列表
@router.get("/admin/categories", response_model=ResultVO[PageResultDTO[CategoryAdminDTO]])
async def list_categories_admin(
    condition: ConditionVO = Depends(),
    service: CategoryService = Depends(get_category_service),
):
    return ResultVO.ok(service.list_categories_admin(condition))


# GET /admin/categories/search - 管理员搜索分类选项
@router.get("/admin/categories/search", response_model=ResultVO[List[CategoryOptionDTO]])
async def list_categories_by_search(
    condition: ConditionVO = Depends(),
    service: CategoryService = Depends(get_category_service),
):
    return ResultVO.ok(service.list_categories_by_search(condition))


# DELETE /admin/categories - 管理员批量删除分类
@router.delete("/admin/categories", response_model=ResultVO)
async def delete_categories(
    category_ids: List[int],
    service: CategoryService = Depends(get_category_service),
):
    service.delete_categories(category_ids)
    return ResultVO.ok()


# POST /admin/categories - 管理员新增或修改分类
@router.post("/admin/categories", response_model=ResultVO)
async def save_or_update_category(
    vo: CategoryVO,
    service: CategoryService = Depends(get_category_service),
):
    service.save_or_update_category(vo)
    return ResultVO.ok()
