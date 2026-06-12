from typing import List, Optional

from fastapi import APIRouter, Depends, Query
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db, get_pagination
from app.schemas.comment import CommentAdminDTO, CommentDTO, CommentVO, ReplyDTO
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO, ReviewVO
from app.services.comment_service import CommentService

router = APIRouter(tags=["评论模块"])


def get_comment_service(db: Session = Depends(get_db)) -> CommentService:
    return CommentService(db=db)


# POST /comments/save - 用户发表评论
@router.post("/comments/save", response_model=ResultVO)
async def save_comment(
    vo: CommentVO,
    user_id: int = Depends(get_current_user_id),
    service: CommentService = Depends(get_comment_service),
):
    service.save_comment(vo, user_id)
    return ResultVO.ok()


# GET /comments - 分页获取评论列表
@router.get("/comments", response_model=ResultVO[PageResultDTO[CommentDTO]])
async def get_comments(
    type: int = Query(...),
    topic_id: Optional[int] = Query(None, alias="topicId"),
    page: tuple = Depends(get_pagination),
    service: CommentService = Depends(get_comment_service),
):
    vo = CommentVO(type=type, topic_id=topic_id, comment_content="")
    return ResultVO.ok(service.list_comments(vo, page[0], page[1]))


# GET /comments/{comment_id}/replies - 获取评论下的回复列表
@router.get("/comments/{comment_id}/replies", response_model=ResultVO[List[ReplyDTO]])
async def list_replies_by_comment_id(
    comment_id: int,
    service: CommentService = Depends(get_comment_service),
):
    return ResultVO.ok(service.list_replies_by_comment_id(comment_id))


# GET /comments/topSix - 获取最新6条评论
@router.get("/comments/topSix", response_model=ResultVO[List[CommentDTO]])
async def list_top_six_comments(service: CommentService = Depends(get_comment_service)):
    return ResultVO.ok(service.list_top_six_comments())


# GET /admin/comments - 管理员分页查询评论列表
@router.get("/admin/comments", response_model=ResultVO[PageResultDTO[CommentAdminDTO]])
async def list_comments_admin(
    condition: ConditionVO = Depends(),
    service: CommentService = Depends(get_comment_service),
):
    return ResultVO.ok(service.list_comments_admin(condition))


# PUT /admin/comments/review - 管理员审核评论
@router.put("/admin/comments/review", response_model=ResultVO)
async def update_comments_review(
    vo: ReviewVO,
    service: CommentService = Depends(get_comment_service),
):
    service.update_comments_review(vo)
    return ResultVO.ok()


# DELETE /admin/comments - 管理员批量删除评论
@router.delete("/admin/comments", response_model=ResultVO)
async def delete_comments(
    comment_ids: List[int],
    service: CommentService = Depends(get_comment_service),
):
    service.delete_comments(comment_ids)
    return ResultVO.ok()
