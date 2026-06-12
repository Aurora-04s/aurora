from typing import List, Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.photo import Photo, PhotoAlbum
from app.schemas.common import ConditionVO, DeleteVO, PageResultDTO
from app.schemas.photo import (
    PhotoAdminDTO,
    PhotoAlbumAdminDTO,
    PhotoAlbumDTO,
    PhotoAlbumVO,
    PhotoDTO,
    PhotoInfoVO,
    PhotoVO,
)
from app.core.exceptions import BizException


class PhotoAlbumService:
    def __init__(self, db: Session):
        self.db = db

    def save_or_update_photo_album(self, vo: PhotoAlbumVO):
        if vo.id:
            album = self.db.query(PhotoAlbum).filter(PhotoAlbum.id == vo.id).first()
            if not album:
                raise BizException("相册不存在")
            album.album_name = vo.album_name
            album.album_desc = vo.album_desc
            album.album_cover = vo.album_cover
            album.status = vo.status
        else:
            album = PhotoAlbum(
                album_name=vo.album_name,
                album_desc=vo.album_desc,
                album_cover=vo.album_cover,
                status=vo.status,
            )
            self.db.add(album)
        self.db.commit()

    def list_photo_albums_admin(self, condition: ConditionVO) -> PageResultDTO[PhotoAlbumAdminDTO]:
        query = self.db.query(
            PhotoAlbum.id,
            PhotoAlbum.album_name,
            PhotoAlbum.album_desc,
            PhotoAlbum.album_cover,
            PhotoAlbum.status,
            func.count(Photo.id).label("photo_count"),
        ).outerjoin(Photo, Photo.album_id == PhotoAlbum.id).filter(PhotoAlbum.is_delete == 0)
        if condition.keywords:
            query = query.filter(PhotoAlbum.album_name.like(f"%{condition.keywords}%"))
        query = query.group_by(PhotoAlbum.id).order_by(PhotoAlbum.id.desc())
        total = query.count()
        results = query.offset((condition.current - 1) * condition.size).limit(condition.size).all()
        records = [PhotoAlbumAdminDTO(
            id=r.id, album_name=r.album_name, album_desc=r.album_desc,
            album_cover=r.album_cover, status=r.status, photo_count=r.photo_count,
        ) for r in results]
        return PageResultDTO(records=records, count=total)

    def list_photo_album_infos_admin(self) -> List[PhotoAlbumDTO]:
        albums = self.db.query(PhotoAlbum).filter(PhotoAlbum.is_delete == 0).all()
        return [PhotoAlbumDTO(id=a.id, album_name=a.album_name) for a in albums]

    def get_photo_album_by_id_admin(self, album_id: int) -> Optional[PhotoAlbumAdminDTO]:
        album = self.db.query(PhotoAlbum).filter(PhotoAlbum.id == album_id).first()
        if not album:
            return None
        photo_count = self.db.query(Photo).filter(Photo.album_id == album_id, Photo.is_delete == 0).count()
        return PhotoAlbumAdminDTO(
            id=album.id, album_name=album.album_name, album_desc=album.album_desc,
            album_cover=album.album_cover, status=album.status, photo_count=photo_count,
        )

    def delete_photo_album_by_id(self, album_id: int):
        self.db.query(Photo).filter(Photo.album_id == album_id).delete(synchronize_session=False)
        self.db.query(PhotoAlbum).filter(PhotoAlbum.id == album_id).delete(synchronize_session=False)
        self.db.commit()

    def list_photo_albums(self) -> List[PhotoAlbumDTO]:
        albums = self.db.query(PhotoAlbum).filter(
            PhotoAlbum.is_delete == 0, PhotoAlbum.status == 1
        ).all()
        result = []
        for a in albums:
            photo_count = self.db.query(Photo).filter(Photo.album_id == a.id, Photo.is_delete == 0).count()
            result.append(PhotoAlbumDTO(
                id=a.id, album_name=a.album_name, album_desc=a.album_desc,
                album_cover=a.album_cover, status=a.status, photo_count=photo_count,
            ))
        return result


class PhotoService:
    def __init__(self, db: Session):
        self.db = db

    def list_photos(self, condition: ConditionVO) -> PageResultDTO[PhotoAdminDTO]:
        query = self.db.query(Photo)
        if condition.album_id is not None:
            query = query.filter(Photo.album_id == condition.album_id)
        if condition.is_delete is not None:
            query = query.filter(Photo.is_delete == condition.is_delete)
        total = query.count()
        photos = query.order_by(Photo.id.desc()).offset(
            (condition.current - 1) * condition.size).limit(condition.size).all()
        records = [PhotoAdminDTO(
            id=p.id, album_id=p.album_id, photo_name=p.photo_name,
            photo_desc=p.photo_desc, photo_src=p.photo_src,
            is_delete=p.is_delete, create_time=p.create_time,
        ) for p in photos]
        return PageResultDTO(records=records, count=total)

    def update_photo(self, vo: PhotoInfoVO):
        photo = self.db.query(Photo).filter(Photo.id == vo.id).first()
        if photo:
            photo.photo_name = vo.photo_name
            photo.photo_desc = vo.photo_desc
            self.db.commit()

    def save_photos(self, vo: PhotoVO):
        for url in (vo.photo_urls or []):
            photo_name = url.split('/')[-1] if url else ''
            self.db.add(Photo(album_id=vo.album_id, photo_src=url, photo_name=photo_name))
        self.db.commit()

    def update_photos_album(self, vo: PhotoVO):
        if vo.photo_ids:
            self.db.query(Photo).filter(Photo.id.in_(vo.photo_ids)).update(
                {Photo.album_id: vo.album_id}, synchronize_session=False
            )
            self.db.commit()

    def update_photo_delete(self, vo: DeleteVO):
        self.db.query(Photo).filter(Photo.id.in_(vo.ids)).update(
            {Photo.is_delete: vo.is_delete}, synchronize_session=False
        )
        self.db.commit()

    def delete_photos(self, photo_ids: List[int]):
        self.db.query(Photo).filter(Photo.id.in_(photo_ids)).delete(synchronize_session=False)
        self.db.commit()

    def list_photos_by_album_id(self, album_id: int, page: int = 1, size: int = 10) -> Optional[PhotoDTO]:
        album = self.db.query(PhotoAlbum).filter(PhotoAlbum.id == album_id).first()
        if not album:
            return None
        query = self.db.query(Photo).filter(
            Photo.album_id == album_id, Photo.is_delete == 0
        )
        total = query.count()
        photos = query.order_by(Photo.id.desc()).offset((page - 1) * size).limit(size).all()
        return PhotoDTO(
            album_cover=album.album_cover,
            album_name=album.album_name,
            photos=[p.photo_src for p in photos if p.photo_src],
            photo_count=total,
        )
