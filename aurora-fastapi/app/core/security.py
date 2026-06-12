from datetime import datetime, timedelta, timezone
from typing import Optional, Union

import bcrypt as _bcrypt
from fastapi import Depends, HTTPException, Request, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from jose import JWTError, jwt
from sqlalchemy.orm import Session

from app.config.database import get_db
from app.config.settings import settings
from app.core.constants import TOKEN_HEADER, TOKEN_PREFIX, LOGIN_USER
from app.core.enums import StatusCodeEnum

bearer_scheme = HTTPBearer(auto_error=False)


def hash_password(password: str) -> str:
    return _bcrypt.hashpw(password.encode(), _bcrypt.gensalt()).decode()


def verify_password(plain_password: str, hashed_password: str) -> bool:
    return _bcrypt.checkpw(plain_password.encode(), hashed_password.encode())


def create_token(subject: Union[str, int], expire_days: int = None) -> str:
    if expire_days is None:
        expire_days = settings.JWT_EXPIRE_DAYS
    expire = datetime.now(timezone.utc) + timedelta(days=expire_days)
    to_encode = {"exp": expire, "sub": str(subject)}
    return jwt.encode(to_encode, settings.JWT_SECRET, algorithm="HS256")


def parse_token(token: str) -> Optional[dict]:
    try:
        payload = jwt.decode(token, settings.JWT_SECRET, algorithms=["HS256"])
        return payload
    except JWTError:
        return None


async def get_current_user_id(
    request: Request,
    credentials: Optional[HTTPAuthorizationCredentials] = Depends(bearer_scheme),
) -> Optional[int]:
    from app.config.redis import redis_client

    if credentials is None:
        token = request.cookies.get("token")
        if not token:
            return None
    else:
        token = credentials.credentials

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


async def require_user_id(
    user_id: Optional[int] = Depends(get_current_user_id),
) -> int:
    if user_id is None:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail=StatusCodeEnum.NO_LOGIN.desc,
        )
    return user_id


async def require_admin(
    user_id: int = Depends(require_user_id),
    db: Session = Depends(get_db),
) -> int:
    from app.models.user import UserRole
    from app.core.enums import RoleEnum

    roles = (
        db.query(UserRole)
        .filter(UserRole.user_id == user_id)
        .all()
    )
    role_ids = [r.role_id for r in roles]
    if RoleEnum.ADMIN.role_id not in role_ids:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail=StatusCodeEnum.AUTHORIZED.desc,
        )
    return user_id
