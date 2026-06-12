from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.common import ConditionVO, ResultVO
from app.schemas.menu import LabelOptionDTO
from app.schemas.resource import ResourceDTO, ResourceVO
from app.services.resource_service import ResourceService

router = APIRouter(tags=["资源模块"])


def get_resource_service(db: Session = Depends(get_db)) -> ResourceService:
    return ResourceService(db=db)


# GET /admin/resources - 管理员查询资源列表
@router.get("/admin/resources", response_model=ResultVO[List[ResourceDTO]])
async def list_resources(
    condition: ConditionVO = Depends(),
    service: ResourceService = Depends(get_resource_service),
):
    return ResultVO.ok(service.list_resources(condition))


# DELETE /admin/resources/{resource_id} - 管理员删除资源
@router.delete("/admin/resources/{resource_id}", response_model=ResultVO)
async def delete_resource(
    resource_id: int,
    service: ResourceService = Depends(get_resource_service),
):
    service.delete_resource(resource_id)
    return ResultVO.ok()


# POST /admin/resources - 管理员新增或修改资源
@router.post("/admin/resources", response_model=ResultVO)
async def save_or_update_resource(
    vo: ResourceVO,
    service: ResourceService = Depends(get_resource_service),
):
    service.save_or_update_resource(vo)
    return ResultVO.ok()


# GET /admin/role/resources - 获取资源选项列表（角色授权用）
@router.get("/admin/role/resources", response_model=ResultVO[List[LabelOptionDTO]])
async def list_resource_option(
    service: ResourceService = Depends(get_resource_service),
):
    return ResultVO.ok(service.list_resource_option())
