from fastapi import APIRouter, Depends, Request, UploadFile
from sqlalchemy.orm import Session
from app.config.redis import get_redis_sync
from app.api.deps import get_db
from app.core.utils import get_ip_address, get_user_agent
from app.schemas.aurora_info import (
    AboutDTO,
    AboutVO,
    AuroraAdminInfoDTO,
    AuroraHomeInfoDTO,
    WebsiteConfigDTO,
    WebsiteConfigVO,
)
from app.schemas.common import ResultVO
from app.services.aurora_info_service import AuroraInfoService

router = APIRouter(tags=["Aurora信息模块"])


def get_aurora_info_service(db: Session = Depends(get_db)) -> AuroraInfoService:
    return AuroraInfoService(db=db, redis_svc=get_redis_sync())


# POST /report - 站点访问上报
@router.post("/report", response_model=ResultVO)
async def report(
    request: Request,
    service: AuroraInfoService = Depends(get_aurora_info_service),
):
    ip = get_ip_address(request)
    ua = get_user_agent(request)
    service.report(ip, ua)
    return ResultVO.ok()


# GET / - 获取前台首页信息
@router.get("/")
@router.get("", response_model=ResultVO[AuroraHomeInfoDTO])
async def get_blog_home_info(service: AuroraInfoService = Depends(get_aurora_info_service)):
    return ResultVO.ok(service.get_aurora_home_info())


# GET /admin - 获取后台管理首页信息
@router.get("/admin", response_model=ResultVO[AuroraAdminInfoDTO])
async def get_blog_back_info(service: AuroraInfoService = Depends(get_aurora_info_service)):
    return ResultVO.ok(service.get_aurora_admin_info())


# PUT /admin/website/config - 管理员更新网站配置
@router.put("/admin/website/config", response_model=ResultVO)
async def update_website_config(
    vo: WebsiteConfigVO,
    service: AuroraInfoService = Depends(get_aurora_info_service),
):
    service.update_website_config(vo)
    return ResultVO.ok()


# GET /admin/website/config - 管理员获取网站配置
@router.get("/admin/website/config", response_model=ResultVO[WebsiteConfigDTO])
async def get_website_config(service: AuroraInfoService = Depends(get_aurora_info_service)):
    return ResultVO.ok(service.get_website_config())


# GET /admin/notice - 获取系统通知公告
@router.get("/admin/notice", response_model=ResultVO)
async def get_notice(service: AuroraInfoService = Depends(get_aurora_info_service)):
    notice = service.get_website_config()
    return ResultVO.ok(data=notice.bulletin if notice else None)


# GET /about - 获取"关于我"页面内容
@router.get("/about", response_model=ResultVO[AboutDTO])
async def get_about(service: AuroraInfoService = Depends(get_aurora_info_service)):
    return ResultVO.ok(service.get_about())


# PUT /admin/about - 管理员更新"关于我"页面
@router.put("/admin/about", response_model=ResultVO)
async def update_about(
    vo: AboutVO,
    service: AuroraInfoService = Depends(get_aurora_info_service),
):
    service.update_about(vo)
    return ResultVO.ok()
