from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.article import TagAdminDTO, TagDTO, TagVO
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.services.tag_service import TagService

router = APIRouter(tags=["标签模块"])


def get_tag_service(db: Session = Depends(get_db)) -> TagService:
    return TagService(db=db)


# GET /tags/all - 获取全部标签列表
@router.get("/tags/all", response_model=ResultVO[List[TagDTO]])
async def list_tags(service: TagService = Depends(get_tag_service)):
    return ResultVO.ok(service.list_tags())


# GET /tags/topTen - 获取使用最多的前10个标签
@router.get("/tags/topTen", response_model=ResultVO[List[TagDTO]])
async def list_top_ten_tags(service: TagService = Depends(get_tag_service)):
    return ResultVO.ok(service.list_top_ten_tags())


# GET /admin/tags - 管理员分页查询标签列表
@router.get("/admin/tags", response_model=ResultVO[PageResultDTO[TagAdminDTO]])
async def list_tags_admin(
    condition: ConditionVO = Depends(),
    service: TagService = Depends(get_tag_service),
):
    return ResultVO.ok(service.list_tags_admin(condition))


# GET /admin/tags/search - 管理员搜索标签
@router.get("/admin/tags/search", response_model=ResultVO[List[TagAdminDTO]])
async def list_tags_admin_by_search(
    condition: ConditionVO = Depends(),
    service: TagService = Depends(get_tag_service),
):
    return ResultVO.ok(service.list_tags_admin_by_search(condition))


# POST /admin/tags - 管理员新增或修改标签
@router.post("/admin/tags", response_model=ResultVO)
async def save_or_update_tag(
    vo: TagVO,
    service: TagService = Depends(get_tag_service),
):
    service.save_or_update_tag(vo)
    return ResultVO.ok()


# DELETE /admin/tags - 管理员批量删除标签
@router.delete("/admin/tags", response_model=ResultVO)
async def delete_tags(
    tag_ids: List[int],
    service: TagService = Depends(get_tag_service),
):
    service.delete_tag(tag_ids)
    return ResultVO.ok()
