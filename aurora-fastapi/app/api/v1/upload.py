from fastapi import APIRouter, Depends, UploadFile, File
from app.schemas.common import ResultVO
from app.api.deps import get_current_user_id
from app.strategies.upload import get_upload_strategy

router = APIRouter(tags=["文件上传模块"])


# POST /admin/articles/images - 上传文章图片
@router.post("/admin/articles/images", response_model=ResultVO)
async def upload_article_image(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
):
    uploader = get_upload_strategy()
    url = uploader.upload_file(file, "aurora/articles/")
    return ResultVO.ok(data=url)


# POST /admin/talks/images - 上传说说图片
@router.post("/admin/talks/images", response_model=ResultVO)
async def upload_talk_image(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
):
    uploader = get_upload_strategy()
    url = uploader.upload_file(file, "aurora/talks/")
    return ResultVO.ok(data=url)


# POST /admin/config/images - 上传网站配置图片
@router.post("/admin/config/images", response_model=ResultVO)
async def upload_config_image(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
):
    uploader = get_upload_strategy()
    url = uploader.upload_file(file, "aurora/config/")
    return ResultVO.ok(data=url)


# POST /admin/photos/upload - 上传相册照片
@router.post("/admin/photos/upload", response_model=ResultVO)
async def upload_photo(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
):
    uploader = get_upload_strategy()
    url = uploader.upload_file(file, "aurora/photos/")
    return ResultVO.ok(data=url)


# POST /admin/photos/albums/upload - 上传相册封面
@router.post("/admin/photos/albums/upload", response_model=ResultVO)
async def upload_album_cover(
    file: UploadFile = File(...),
    user_id: int = Depends(get_current_user_id),
):
    uploader = get_upload_strategy()
    url = uploader.upload_file(file, "aurora/albums/")
    return ResultVO.ok(data=url)
