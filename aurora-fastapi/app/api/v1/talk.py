from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db, get_pagination
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.schemas.talk import TalkAdminDTO, TalkDTO, TalkVO
from app.services.talk_service import TalkService

router = APIRouter(tags=["说说模块"])


def get_talk_service(db: Session = Depends(get_db)) -> TalkService:
    return TalkService(db=db)


# GET /talks - 分页获取说说列表
@router.get("/talks", response_model=ResultVO[PageResultDTO[TalkDTO]])
async def list_talks(
    page: tuple = Depends(get_pagination),
    service: TalkService = Depends(get_talk_service),
):
    return ResultVO.ok(service.list_talks(page[0], page[1]))


# GET /talks/{talk_id} - 根据ID获取说说详情
@router.get("/talks/{talk_id}", response_model=ResultVO[TalkDTO])
async def get_talk_by_id(
    talk_id: int,
    service: TalkService = Depends(get_talk_service),
):
    data = service.get_talk_by_id(talk_id)
    return ResultVO.ok(data) if data else ResultVO.fail("说说不存在")


# POST /admin/talks - 管理员新增或修改说说
@router.post("/admin/talks", response_model=ResultVO)
async def save_or_update_talk(
    vo: TalkVO,
    user_id: int = Depends(get_current_user_id),
    service: TalkService = Depends(get_talk_service),
):
    service.save_or_update_talk(vo, user_id)
    return ResultVO.ok()


# DELETE /admin/talks - 管理员批量删除说说
@router.delete("/admin/talks", response_model=ResultVO)
async def delete_talks(
    talk_ids: List[int],
    service: TalkService = Depends(get_talk_service),
):
    service.delete_talks(talk_ids)
    return ResultVO.ok()


# GET /admin/talks - 管理员分页查询说说列表
@router.get("/admin/talks", response_model=ResultVO[PageResultDTO[TalkAdminDTO]])
async def list_back_talks(
    condition: ConditionVO = Depends(),
    service: TalkService = Depends(get_talk_service),
):
    return ResultVO.ok(service.list_back_talks(condition))


# GET /admin/talks/{talk_id} - 管理员获取说说详情
@router.get("/admin/talks/{talk_id}", response_model=ResultVO[TalkAdminDTO])
async def get_back_talk_by_id(
    talk_id: int,
    service: TalkService = Depends(get_talk_service),
):
    data = service.get_back_talk_by_id(talk_id)
    return ResultVO.ok(data) if data else ResultVO.fail("说说不存在")
