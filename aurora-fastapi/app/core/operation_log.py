import re
import traceback

from app.config.database import SessionLocal
from app.models.log import OperationLog
from app.models.user import UserInfo
from app.core.security import parse_token
from app.core.utils import get_ip_address

URL_MODULE_MAP = [
    (r'^/api/admin/articles?', '文章模块'),
    (r'^/api/admin/categories?', '分类模块'),
    (r'^/api/admin/tags?', '标签模块'),
    (r'^/api/admin/comments?', '评论模块'),
    (r'^/api/admin/talks?', '说说模块'),
    (r'^/api/admin/photos/albums?', '相册模块'),
    (r'^/api/admin/photos?', '照片模块'),
    (r'^/api/admin/links', '友链模块'),
    (r'^/api/admin/roles', '角色模块'),
    (r'^/api/admin/users?', '用户模块'),
    (r'^/api/admin/menus', '菜单模块'),
    (r'^/api/admin/resources?', '资源模块'),
    (r'^/api/admin/website/config', '网站配置'),
    (r'^/api/admin/about', '关于页面'),
    (r'^/api/admin/notice', '公告'),
    (r'^/api/admin/password', '密码'),
    (r'^/api/admin/upload', '上传'),
]

METHOD_TYPE_MAP = {
    'POST': '新增',
    'PUT': '修改',
    'DELETE': '删除',
}


def _get_module(path: str) -> str:
    for pattern, module in URL_MODULE_MAP:
        if re.match(pattern, path):
            return module
    return '其他'


async def log_operation_middleware(request, call_next):
    response = await call_next(request)

    path = request.url.path
    method = request.method

    if not path.startswith('/api/admin/'):
        return response
    if method not in ('POST', 'PUT', 'DELETE'):
        return response
    if 'operation/logs' in path or 'exception/logs' in path:
        return response

    try:
        _save_log(request, path, method)
    except Exception:
        traceback.print_exc()

    return response


def _save_log(request, path: str, method: str):
    user_id = None
    nickname = None
    auth_header = request.headers.get('authorization', '')
    token = auth_header.replace('Bearer ', '') if auth_header else ''
    if token:
        payload = parse_token(token)
        if payload:
            user_id_str = payload.get('sub')
            if user_id_str:
                user_id = int(user_id_str)

    db = SessionLocal()
    try:
        if user_id:
            user = db.query(UserInfo).filter(UserInfo.id == user_id).first()
            if user:
                nickname = user.nickname

        module = _get_module(path)
        opt_type = METHOD_TYPE_MAP.get(method, '其他')

        params = str(dict(request.query_params))

        log = OperationLog(
            opt_module=module,
            opt_uri=path,
            opt_type=opt_type,
            opt_method=f'{method} {path}',
            opt_desc=f'{opt_type}{module}',
            request_method=method,
            request_param=params,
            response_data="",
            user_id=user_id or 0,
            nickname=nickname or "",
            ip_address=get_ip_address(request),
            ip_source="",
        )
        db.add(log)
        db.commit()
    finally:
        db.close()
