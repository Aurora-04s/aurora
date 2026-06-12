from fastapi import APIRouter, UploadFile, File
from app.schemas.common import ResultVO
from app.services.ocr_service import OcrService

router = APIRouter(tags=["工具箱模块"])


@router.post("/toolbox/ocr", response_model=ResultVO)
async def ocr_recognize(file: UploadFile = File(...)):
    image_bytes = await file.read()
    text = OcrService().recognize(image_bytes)
    return ResultVO.ok(data=text)
