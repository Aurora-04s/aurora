from datetime import datetime
from typing import List, Optional

from app.schemas.base import CamelModel


# 前台展示的相册 DTO，包含封面和照片数量
class PhotoAlbumDTO(CamelModel):
    id: Optional[int] = None
    album_name: Optional[str] = None
    album_desc: Optional[str] = None
    album_cover: Optional[str] = None
    status: Optional[int] = None
    photo_count: Optional[int] = 0


# 后台管理的相册 DTO
class PhotoAlbumAdminDTO(CamelModel):
    id: Optional[int] = None
    album_name: Optional[str] = None
    album_desc: Optional[str] = None
    album_cover: Optional[str] = None
    status: Optional[int] = None
    photo_count: Optional[int] = 0


# 后台管理的照片 DTO，包含照片的完整信息
class PhotoAdminDTO(CamelModel):
    id: Optional[int] = None
    album_id: Optional[int] = None
    photo_name: Optional[str] = None
    photo_desc: Optional[str] = None
    photo_src: Optional[str] = None
    is_delete: Optional[int] = None
    create_time: Optional[datetime] = None


# 前台相册详情 DTO，包含相册信息和照片列表
class PhotoDTO(CamelModel):
    album_cover: Optional[str] = None
    album_name: Optional[str] = None
    photos: Optional[List[str]] = None
    photo_count: Optional[int] = 0


# 相册操作 VO（前端传入），用于新增/编辑相册时接收表单数据
class PhotoAlbumVO(CamelModel):
    id: Optional[int] = None
    album_name: str
    album_desc: Optional[str] = None
    album_cover: str
    status: int


# 照片信息操作 VO，用于修改照片名称和描述
class PhotoInfoVO(CamelModel):
    id: int
    photo_name: str
    photo_desc: Optional[str] = None


# 照片操作 VO，用于上传、移动或删除照片时传递参数
class PhotoVO(CamelModel):
    album_id: int
    photo_urls: Optional[List[str]] = None
    photo_ids: Optional[List[int]] = None
