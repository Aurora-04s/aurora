from typing import List

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_db
from app.schemas.common import ConditionVO, PageResultDTO, ResultVO
from app.schemas.log import ExceptionLogDTO, OperationLogDTO
from app.services.aurora_info_service import ExceptionLogService, OperationLogService

router = APIRouter(tags=["日志模块"])


def get_operation_log_service(db: Session = Depends(get_db)) -> OperationLogService:
    return OperationLogService(db=db)


def get_exception_log_service(db: Session = Depends(get_db)) -> ExceptionLogService:
    return ExceptionLogService(db=db)


# GET /admin/operation/logs - 管理员分页查询操作日志
@router.get("/admin/operation/logs", response_model=ResultVO[PageResultDTO[OperationLogDTO]])
async def list_operation_logs(
    condition: ConditionVO = Depends(),
    service: OperationLogService = Depends(get_operation_log_service),
):
    return ResultVO.ok(service.list_operation_logs(condition))


# DELETE /admin/operation/logs - 管理员批量删除操作日志
@router.delete("/admin/operation/logs", response_model=ResultVO)
async def delete_operation_logs(
    log_ids: List[int],
    service: OperationLogService = Depends(get_operation_log_service),
):
    service.remove_by_ids(log_ids)
    return ResultVO.ok()


# GET /admin/exception/logs - 管理员分页查询异常日志
@router.get("/admin/exception/logs", response_model=ResultVO[PageResultDTO[ExceptionLogDTO]])
async def list_exception_logs(
    condition: ConditionVO = Depends(),
    service: ExceptionLogService = Depends(get_exception_log_service),
):
    return ResultVO.ok(service.list_exception_logs(condition))


# DELETE /admin/exception/logs - 管理员批量删除异常日志
@router.delete("/admin/exception/logs", response_model=ResultVO)
async def delete_exception_logs(
    log_ids: List[int],
    service: ExceptionLogService = Depends(get_exception_log_service),
):
    service.remove_by_ids(log_ids)
    return ResultVO.ok()
