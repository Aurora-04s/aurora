import uvicorn
from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

from app.api.v1 import (
    article,
    category,
    tag,
    comment,
    talk,
    photo,
    friend_link,
    auth,
    user,
    role,
    resource,
    menu,
    aurora_info,
    log,
    job,
    upload,
    ocr,
)
from app.config.database import engine, Base, SessionLocal
from app.config.settings import settings
from app.core.exceptions import BizException
from app.core.operation_log import log_operation_middleware
from app.services.aurora_info_service import ExceptionLogService

app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    description="Aurora Blog API - FastAPI 重构版",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
app.middleware('http')(log_operation_middleware)


@app.exception_handler(BizException)
async def biz_exception_handler(request: Request, exc: BizException):
    _save_exception_log(request, exc)
    return JSONResponse(
        status_code=200,
        content={
            "flag": False,
            "code": exc.code,
            "message": exc.message,
            "data": None,
        },
    )


@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    _save_exception_log(request, exc)
    return JSONResponse(
        status_code=200,
        content={
            "flag": False,
            "code": 50000,
            "message": str(exc) or "系统异常",
            "data": None,
        },
    )


def _save_exception_log(request: Request, exc: Exception):
    try:
        db = SessionLocal()
        try:
            ExceptionLogService(db=db).save_exception_log(request, exc)
        finally:
            db.close()
    except Exception:
        import traceback
        traceback.print_exc()


app.include_router(article.router, prefix="/api")
app.include_router(category.router, prefix="/api")
app.include_router(tag.router, prefix="/api")
app.include_router(comment.router, prefix="/api")
app.include_router(talk.router, prefix="/api")
app.include_router(photo.router, prefix="/api")
app.include_router(friend_link.router, prefix="/api")
app.include_router(auth.router, prefix="/api")
app.include_router(user.router, prefix="/api")
app.include_router(role.router, prefix="/api")
app.include_router(resource.router, prefix="/api")
app.include_router(menu.router, prefix="/api")
app.include_router(aurora_info.router, prefix="/api")
app.include_router(log.router, prefix="/api")
app.include_router(job.router, prefix="/api")
app.include_router(upload.router, prefix="/api")
app.include_router(ocr.router, prefix="/api")


@app.on_event("startup")
async def startup():
    Base.metadata.create_all(bind=engine)


@app.get("/health")
@app.get("/api/health")
async def health():
    return {"status": "ok"}


if __name__ == "__main__":
    uvicorn.run("app.main:app", host="0.0.0.0", port=8080, reload=True)
