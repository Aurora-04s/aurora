from typing import Optional

from fastapi import Depends, Request
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.orm import Session

from app.config.database import get_db
from app.config.settings import settings
from app.core.security import parse_token
from app.core.constants import LOGIN_USER

bearer_scheme = HTTPBearer(auto_error=False)


async def get_pagination(request: Request) -> tuple[int, int]:
    page = request.query_params.get("current", 1)
    size = request.query_params.get("size", 10)
    try:
        page = int(page)
    except (ValueError, TypeError):
        page = 1
    try:
        size = int(size)
    except (ValueError, TypeError):
        size = 10
    if page < 1:
        page = 1
    if size < 1:
        size = 10
    return page, size


async def get_current_user_id(
    request: Request,
    credentials: Optional[HTTPAuthorizationCredentials] = Depends(bearer_scheme),
) -> Optional[int]:
    from app.config.redis import redis_client

    token = None
    if credentials is not None:
        token = credentials.credentials
    if not token:
        token = request.cookies.get("token")
    if not token:
        return None

    payload = parse_token(token)
    if payload is None:
        return None
    subject = payload.get("sub")
    if subject is None:
        return None

    login_key = f"{LOGIN_USER}:{subject}"
    exists = await redis_client.exists(login_key)
    if not exists:
        return None
    return int(subject)
