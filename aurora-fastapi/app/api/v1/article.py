from typing import List, Optional

from fastapi import APIRouter, Depends, File, Query, UploadFile, Body
from sqlalchemy.orm import Session

from app.api.deps import get_current_user_id, get_db, get_pagination
from app.config.redis import get_redis_sync
from app.schemas.article import (
    ArticleAdminDTO,
    ArticleAdminViewDTO,
    ArticleCardDTO,
    ArticleDTO,
    ArticlePasswordVO,
    ArticleSearchDTO,
    ArticleTopFeaturedVO,
    ArticleVO,
    ArchiveDTO,
    TopAndFeaturedArticlesDTO,
)
from app.schemas.common import ConditionVO, DeleteVO, PageResultDTO, ResultVO
from app.services.article_service import ArticleService
from app.strategies.upload import get_upload_strategy

router = APIRouter(tags=["文章模块"])


def get_article_service(db: Session = Depends(get_db)) -> ArticleService:
    return ArticleService(db=db, redis_svc=get_redis_sync(), upload_svc=get_upload_strategy())


# GET /articles/topAndFeatured - 获取置顶和推荐文章
@router.get("/articles/topAndFeatured", response_model=ResultVO[TopAndFeaturedArticlesDTO])
async def list_top_and_featured(service: ArticleService = Depends(get_article_service)):
    return ResultVO.ok(service.list_top_and_featured())


# GET /articles/all - 分页获取所有文章
@router.get("/articles/all", response_model=ResultVO[PageResultDTO[ArticleCardDTO]])
async def list_articles(
    page: tuple = Depends(get_pagination),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_articles(page[0], page[1]))


# GET /articles/categoryId - 根据分类ID分页获取文章列表
@router.get("/articles/categoryId", response_model=ResultVO[PageResultDTO[ArticleCardDTO]])
async def get_articles_by_category(
    category_id: int = Query(..., alias="categoryId"),
    page: tuple = Depends(get_pagination),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_articles_by_category(category_id, page[0], page[1]))


# GET /articles/tagId - 根据标签ID分页获取文章列表
@router.get("/articles/tagId", response_model=ResultVO[PageResultDTO[ArticleCardDTO]])
async def list_articles_by_tag(
    tag_id: int = Query(..., alias="tagId"),
    page: tuple = Depends(get_pagination),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_articles_by_tag(tag_id, page[0], page[1]))


# GET /articles/search - 搜索文章
@router.get("/articles/search", response_model=ResultVO[List[ArticleSearchDTO]])
async def search_articles(
    keywords: str = Query(""),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_articles_by_search(keywords))


# GET /articles/{article_id} - 根据文章ID获取文章详情
@router.get("/articles/{article_id}", response_model=ResultVO[ArticleDTO])
async def get_article_by_id(
    article_id: int,
    user_id: Optional[int] = Depends(get_current_user_id),
    service: ArticleService = Depends(get_article_service),
):
    data = service.get_article_by_id(article_id, user_id)
    return ResultVO.ok(data) if data else ResultVO.fail("文章不存在")


# POST /articles/access - 验证文章密码
@router.post("/articles/access", response_model=ResultVO)
async def access_article(
    vo: ArticlePasswordVO,
    user_id: int = Depends(get_current_user_id),
    service: ArticleService = Depends(get_article_service),
):
    service.access_article(vo.article_id, vo.article_password, user_id)
    return ResultVO.ok()


# GET /archives/all - 分页获取文章归档列表
@router.get("/archives/all", response_model=ResultVO[PageResultDTO[ArchiveDTO]])
async def list_archives(
    page: tuple = Depends(get_pagination),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_archives(page[0], page[1]))


# GET /admin/articles - 管理员分页获取文章列表
@router.get("/admin/articles", response_model=ResultVO[PageResultDTO[ArticleAdminDTO]])
async def list_articles_admin(
    condition: ConditionVO = Depends(),
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.list_articles_admin(condition))


# POST /admin/articles - 管理员新增或修改文章
@router.post("/admin/articles", response_model=ResultVO)
async def save_or_update_article(
    vo: ArticleVO,
    user_id: int = Depends(get_current_user_id),
    service: ArticleService = Depends(get_article_service),
):
    service.save_or_update_article(vo, user_id)
    return ResultVO.ok()


# PUT /admin/articles/topAndFeatured - 设置文章置顶/推荐状态
@router.put("/admin/articles/topAndFeatured", response_model=ResultVO)
async def update_article_top_and_featured(
    vo: ArticleTopFeaturedVO,
    service: ArticleService = Depends(get_article_service),
):
    service.update_top_and_featured(vo.id, vo.is_top, vo.is_featured)
    return ResultVO.ok()


# PUT /admin/articles - 逻辑删除/恢复文章
@router.put("/admin/articles", response_model=ResultVO)
async def update_article_delete(
    vo: DeleteVO,
    service: ArticleService = Depends(get_article_service),
):
    service.update_delete(vo.ids, vo.is_delete)
    return ResultVO.ok()


# DELETE /admin/articles/delete - 彻底删除文章
@router.delete("/admin/articles/delete", response_model=ResultVO)
async def delete_articles(
    article_ids: List[int],
    service: ArticleService = Depends(get_article_service),
):
    service.delete_articles(article_ids)
    return ResultVO.ok()


# GET /admin/articles/{article_id} - 管理员查看文章详情
@router.get("/admin/articles/{article_id}", response_model=ResultVO[ArticleAdminViewDTO])
async def get_article_back_by_id(
    article_id: int,
    service: ArticleService = Depends(get_article_service),
):
    return ResultVO.ok(service.get_article_by_id_admin(article_id))


# POST /admin/articles/export - 管理员导出文章
@router.post("/admin/articles/export", response_model=ResultVO)
async def export_articles(
    article_ids: List[int] = Body(...),
    service: ArticleService = Depends(get_article_service),
):
    url_res = service.export_articles(article_ids)
    return ResultVO.ok(data=url_res, message="导出成功")


# POST /admin/articles/import - 管理员导入文章
@router.post("/admin/articles/import", response_model=ResultVO)
async def import_articles(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
    service: ArticleService = Depends(get_article_service),
):
    service.import_articles(file, user_id)
    return ResultVO.ok(message="导入成功")
