from typing import List, Optional

from sqlalchemy.orm import Session

from app.models.menu import Menu, RoleMenu
from app.models.user import UserRole
from app.schemas.common import ConditionVO
from app.schemas.menu import IsHiddenVO, LabelOptionDTO, MenuDTO, MenuVO, UserMenuDTO


class MenuService:
    def __init__(self, db: Session):
        self.db = db

    def list_menus(self, condition: ConditionVO) -> List[MenuDTO]:
        query = self.db.query(Menu)
        if condition.keywords:
            query = query.filter(Menu.name.like(f"%{condition.keywords}%"))
        menus = query.order_by(Menu.order_num.asc()).all()
        parent_map = {}
        for m in menus:
            if m.parent_id is None:
                parent_map[m.id] = MenuDTO(
                    id=m.id,
                    name=m.name,
                    path=m.path,
                    component=m.component,
                    icon=m.icon,
                    order_num=m.order_num,
                    parent_id=m.parent_id,
                    is_hidden=m.is_hidden,
                    create_time=m.create_time,
                    children=[],
                )
        result = []
        for m in menus:
            if m.parent_id is not None and m.parent_id in parent_map:
                child = MenuDTO(
                    id=m.id,
                    name=m.name,
                    path=m.path,
                    component=m.component,
                    icon=m.icon,
                    order_num=m.order_num,
                    parent_id=m.parent_id,
                    is_hidden=m.is_hidden,
                    create_time=m.create_time,
                )
                parent_map[m.parent_id].children.append(child)
            elif m.parent_id is None:
                result.append(parent_map[m.id])
        return result

    def save_or_update_menu(self, vo: MenuVO):
        if vo.id:
            menu = self.db.query(Menu).filter(Menu.id == vo.id).first()
            if not menu:
                raise BizException("菜单不存在")
            menu.name = vo.name
            menu.icon = vo.icon
            menu.path = vo.path
            menu.component = vo.component
            menu.order_num = vo.order_num
            menu.parent_id = vo.parent_id
            menu.is_hidden = vo.is_hidden
        else:
            menu = Menu(
                name=vo.name,
                icon=vo.icon,
                path=vo.path,
                component=vo.component,
                order_num=vo.order_num,
                parent_id=vo.parent_id,
                is_hidden=vo.is_hidden or 0,
            )
            self.db.add(menu)
        self.db.commit()

    def update_menu_is_hidden(self, vo: IsHiddenVO):
        menu = self.db.query(Menu).filter(Menu.id == vo.id).first()
        if menu:
            menu.is_hidden = vo.is_hidden
            self.db.commit()

    def delete_menu(self, menu_id: int):
        self.db.query(RoleMenu).filter(RoleMenu.menu_id == menu_id).delete(synchronize_session=False)
        self.db.query(Menu).filter(Menu.parent_id == menu_id).delete(synchronize_session=False)
        self.db.query(Menu).filter(Menu.id == menu_id).delete(synchronize_session=False)
        self.db.commit()

    def list_menu_options(self) -> List[LabelOptionDTO]:
        menus = self.db.query(Menu).filter(Menu.parent_id.is_(None)).order_by(Menu.order_num.asc()).all()
        result = []
        for m in menus:
            children = self.db.query(Menu).filter(Menu.parent_id == m.id).order_by(Menu.order_num.asc()).all()
            result.append(LabelOptionDTO(
                id=m.id,
                label=m.name,
                children=[LabelOptionDTO(id=c.id, label=c.name) for c in children],
            ))
        return result

    def list_user_menus(self, user_info_id: int) -> List[UserMenuDTO]:
        menu_ids = (
            self.db.query(RoleMenu.menu_id)
            .join(UserRole, UserRole.role_id == RoleMenu.role_id)
            .filter(UserRole.user_id == user_info_id)
            .distinct()
            .all()
        )
        menu_ids = [m[0] for m in menu_ids]
        if not menu_ids:
            return []
        stored_menus = self.db.query(Menu).filter(Menu.id.in_(menu_ids)).all()
        parent_ids = []
        for m in stored_menus:
            if m.parent_id is not None and m.parent_id not in menu_ids:
                parent_ids.append(m.parent_id)
        if parent_ids:
            menu_ids.extend(parent_ids)
        menus = self.db.query(Menu).filter(Menu.id.in_(menu_ids)).order_by(Menu.order_num.asc()).all()
        parent_map = {}
        for m in menus:
            if m.parent_id is None:
                parent_map[m.id] = UserMenuDTO(
                    id=m.id,
                    name=m.name,
                    path=m.path,
                    component=m.component,
                    icon=m.icon,
                    order_num=m.order_num,
                    parent_id=m.parent_id,
                    is_hidden=m.is_hidden,
                    children=[],
                )
        result = []
        for m in menus:
            if m.parent_id is not None and m.parent_id in parent_map:
                child = UserMenuDTO(
                    id=m.id,
                    name=m.name,
                    path=m.path,
                    component=m.component,
                    icon=m.icon,
                    order_num=m.order_num,
                    parent_id=m.parent_id,
                    is_hidden=1 if (m.path and ':' in m.path) else m.is_hidden,
                )
                parent_map[m.parent_id].children.append(child)
            elif m.parent_id is None:
                result.append(parent_map[m.id])
        return result


from app.core.exceptions import BizException
