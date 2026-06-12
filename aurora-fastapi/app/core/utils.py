import hashlib
import re
from typing import Any, Dict, List, Optional, TypeVar, Union

from fastapi import Request
from sqlalchemy.orm import Session

T = TypeVar("T")


def bean_copy(obj: Any, target_cls: type, exclude: set = None) -> Any:
    if obj is None:
        return None
    if exclude is None:
        exclude = set()
    fields = {k: v for k, v in obj.__dict__.items() if not k.startswith("_") and k not in exclude}
    return target_cls(**fields)


def bean_copy_list(objs: List[Any], target_cls: type, exclude: set = None) -> List[Any]:
    return [bean_copy(o, target_cls, exclude) for o in objs if o is not None]


def md5_hash(text: str) -> str:
    return hashlib.md5(text.encode()).hexdigest()


def get_ip_address(request: Request) -> str:
    x_forwarded_for = request.headers.get("X-Forwarded-For")
    if x_forwarded_for:
        return x_forwarded_for.split(",")[0].strip()
    x_real_ip = request.headers.get("X-Real-IP")
    if x_real_ip:
        return x_real_ip.strip()
    return request.client.host if request.client else "127.0.0.1"


def get_user_agent(request: Request) -> str:
    return request.headers.get("User-Agent", "")


def extract_html_text(html: str) -> str:
    clean = re.sub(r"<[^>]+>", "", html)
    return clean.strip()


def paginate(
    db: Session,
    model: Any,
    query: Any = None,
    page: int = 1,
    size: int = 10,
    order_by: Any = None,
) -> tuple[List[Any], int]:
    q = query if query is not None else db.query(model)
    total = q.count()
    if page < 1:
        page = 1
    if size < 1:
        size = 10
    offset = (page - 1) * size
    if order_by is not None:
        q = q.order_by(order_by)
    items = q.offset(offset).limit(size).all()
    return items, total


def get_page_params(request: Request) -> tuple[int, int]:
    try:
        page = int(request.query_params.get("current", 1))
    except (ValueError, TypeError):
        page = 1
    try:
        size = int(request.query_params.get("size", 10))
    except (ValueError, TypeError):
        size = 10
    return page, size
