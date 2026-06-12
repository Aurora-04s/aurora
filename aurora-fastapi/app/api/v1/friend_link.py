from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.schemas.friend_link import FriendLinkAdminDTO, FriendLinkDTO, FriendLinkVO
from app.services.friend_link_service import FriendLinkService

router = APIRouter(tags=["友链模块"])


def get_friend_link_service(db: Session = Depends(get_db)) -> FriendLinkService:
    return FriendLinkService(db=db)


# GET /links - 获取全部友链列表
@router.get("/links", response_model=ResultVO[List[FriendLinkDTO]])
async def list_friend_links(service: FriendLinkService = Depends(get_friend_link_service)):
    return ResultVO.ok(service.list_friend_links())


# GET /admin/links - 管理员分页查询友链列表
@router.get("/admin/links", response_model=ResultVO[PageResultDTO[FriendLinkAdminDTO]])
async def list_friend_links_admin(
    condition: ConditionVO = Depends(),
    service: FriendLinkService = Depends(get_friend_link_service),
):
    return ResultVO.ok(service.list_friend_links_admin(condition))


# POST /admin/links - 管理员新增或修改友链
@router.post("/admin/links", response_model=ResultVO)
async def save_or_update_friend_link(
    vo: FriendLinkVO,
    service: FriendLinkService = Depends(get_friend_link_service),
):
    service.save_or_update_friend_link(vo)
    return ResultVO.ok()


# DELETE /admin/links - 管理员批量删除友链
@router.delete("/admin/links", response_model=ResultVO)
async def delete_friend_links(
    link_ids: List[int],
    service: FriendLinkService = Depends(get_friend_link_service),
):
    service.delete_friend_links(link_ids)
    return ResultVO.ok()
