from typing import List

from fastapi import APIRouter, Depends, Query, UploadFile
from sqlalchemy.orm import Session

from app.api.deps import get_db, get_pagination
from app.schemas.common import ConditionVO, DeleteVO, PageResultDTO, ResultVO
from app.schemas.photo import (
    PhotoAdminDTO,
    PhotoAlbumAdminDTO,
    PhotoAlbumDTO,
    PhotoAlbumVO,
    PhotoDTO,
    PhotoInfoVO,
    PhotoVO,
)
from app.services.photo_service import PhotoAlbumService, PhotoService

router = APIRouter(tags=["相册/照片模块"])


def get_album_service(db: Session = Depends(get_db)) -> PhotoAlbumService:
    return PhotoAlbumService(db=db)


def get_photo_service(db: Session = Depends(get_db)) -> PhotoService:
    return PhotoService(db=db)


# POST /admin/photos/albums - 管理员新增或修改相册
@router.post("/admin/photos/albums", response_model=ResultVO)
async def save_or_update_photo_album(
    vo: PhotoAlbumVO,
    service: PhotoAlbumService = Depends(get_album_service),
):
    service.save_or_update_photo_album(vo)
    return ResultVO.ok()


# GET /admin/photos/albums - 管理员分页查询相册列表
@router.get("/admin/photos/albums", response_model=ResultVO[PageResultDTO[PhotoAlbumAdminDTO]])
async def list_photo_albums_admin(
    condition: ConditionVO = Depends(),
    service: PhotoAlbumService = Depends(get_album_service),
):
    return ResultVO.ok(service.list_photo_albums_admin(condition))


# GET /admin/photos/albums/info - 管理员获取所有相册简要信息
@router.get("/admin/photos/albums/info", response_model=ResultVO[List[PhotoAlbumDTO]])
async def list_photo_album_infos_admin(
    service: PhotoAlbumService = Depends(get_album_service),
):
    return ResultVO.ok(service.list_photo_album_infos_admin())


# GET /admin/photos/albums/{album_id}/info - 管理员获取相册详情
@router.get("/admin/photos/albums/{album_id}/info", response_model=ResultVO[PhotoAlbumAdminDTO])
async def get_photo_album_back_by_id(
    album_id: int,
    service: PhotoAlbumService = Depends(get_album_service),
):
    data = service.get_photo_album_by_id_admin(album_id)
    return ResultVO.ok(data) if data else ResultVO.fail("相册不存在")


# DELETE /admin/photos/albums/{album_id} - 管理员删除相册
@router.delete("/admin/photos/albums/{album_id}", response_model=ResultVO)
async def delete_photo_album_by_id(
    album_id: int,
    service: PhotoAlbumService = Depends(get_album_service),
):
    service.delete_photo_album_by_id(album_id)
    return ResultVO.ok()


# GET /photos/albums - 获取所有相册列表
@router.get("/photos/albums", response_model=ResultVO[List[PhotoAlbumDTO]])
async def list_photo_albums(
    service: PhotoAlbumService = Depends(get_album_service),
):
    return ResultVO.ok(service.list_photo_albums())


# GET /admin/photos - 管理员分页查询照片列表
@router.get("/admin/photos", response_model=ResultVO[PageResultDTO[PhotoAdminDTO]])
async def list_photos(
    condition: ConditionVO = Depends(),
    service: PhotoService = Depends(get_photo_service),
):
    return ResultVO.ok(service.list_photos(condition))


# PUT /admin/photos - 管理员更新照片信息
@router.put("/admin/photos", response_model=ResultVO)
async def update_photo(
    vo: PhotoInfoVO,
    service: PhotoService = Depends(get_photo_service),
):
    service.update_photo(vo)
    return ResultVO.ok()


# POST /admin/photos - 管理员批量新增照片
@router.post("/admin/photos", response_model=ResultVO)
async def save_photos(
    vo: PhotoVO,
    service: PhotoService = Depends(get_photo_service),
):
    service.save_photos(vo)
    return ResultVO.ok()


# PUT /admin/photos/album - 管理员批量移动照片到其他相册
@router.put("/admin/photos/album", response_model=ResultVO)
async def update_photos_album(
    vo: PhotoVO,
    service: PhotoService = Depends(get_photo_service),
):
    service.update_photos_album(vo)
    return ResultVO.ok()


# PUT /admin/photos/delete - 管理员批量逻辑删除/恢复照片
@router.put("/admin/photos/delete", response_model=ResultVO)
async def update_photo_delete(
    vo: DeleteVO,
    service: PhotoService = Depends(get_photo_service),
):
    service.update_photo_delete(vo)
    return ResultVO.ok()


# DELETE /admin/photos - 管理员彻底删除照片
@router.delete("/admin/photos", response_model=ResultVO)
async def delete_photos(
    photo_ids: List[int],
    service: PhotoService = Depends(get_photo_service),
):
    service.delete_photos(photo_ids)
    return ResultVO.ok()


# GET /albums/{album_id}/photos - 分页获取相册下的照片
@router.get("/albums/{album_id}/photos", response_model=ResultVO[PhotoDTO])
async def list_photos_by_album_id(
    album_id: int,
    page: tuple = Depends(get_pagination),
    service: PhotoService = Depends(get_photo_service),
):
    data = service.list_photos_by_album_id(album_id, page[0], page[1])
    return ResultVO.ok(data) if data else ResultVO.fail("相册不存在")
