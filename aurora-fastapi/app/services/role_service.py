from typing import List

from sqlalchemy.orm import Session

from app.models.user import Role
from app.models.menu import RoleMenu
from app.models.resource import RoleResource
from app.models.user import UserRole
from app.schemas.common import ConditionVO, PageResultDTO
from app.schemas.role import RoleDTO, RoleVO
from app.schemas.user import UserRoleDTO


class RoleService:
    def __init__(self, db: Session):
        self.db = db

    def list_user_roles(self) -> List[UserRoleDTO]:
        roles = self.db.query(Role).all()
        return [UserRoleDTO(id=r.id, role_name=r.role_name) for r in roles]

    def list_roles(self, condition: ConditionVO) -> PageResultDTO[RoleDTO]:
        query = self.db.query(Role)
        if condition.keywords:
            query = query.filter(Role.role_name.like(f"%{condition.keywords}%"))
        total = query.count()
        roles = query.offset((condition.current - 1) * condition.size).limit(condition.size).all()
        records = []
        for r in roles:
            resource_ids = [rr.resource_id for rr in self.db.query(RoleResource).filter(RoleResource.role_id == r.id).all()]
            menu_ids = [rm.menu_id for rm in self.db.query(RoleMenu).filter(RoleMenu.role_id == r.id).all()]
            records.append(RoleDTO(
                id=r.id,
                role_name=r.role_name,
                create_time=r.create_time,
                is_disable=r.is_disable,
                resource_ids=resource_ids,
                menu_ids=menu_ids,
            ))
        return PageResultDTO(records=records, count=total)

    def save_or_update_role(self, vo: RoleVO):
        if vo.id:
            role = self.db.query(Role).filter(Role.id == vo.id).first()
            if not role:
                raise BizException("角色不存在")
            role.role_name = vo.role_name
        else:
            role = Role(role_name=vo.role_name)
            self.db.add(role)
        self.db.flush()

        self.db.query(RoleResource).filter(RoleResource.role_id == role.id).delete(synchronize_session=False)
        self.db.query(RoleMenu).filter(RoleMenu.role_id == role.id).delete(synchronize_session=False)
        for rid in (vo.resource_ids or []):
            self.db.add(RoleResource(role_id=role.id, resource_id=rid))
        for mid in (vo.menu_ids or []):
            self.db.add(RoleMenu(role_id=role.id, menu_id=mid))
        self.db.commit()

    def delete_roles(self, ids: List[int]):
        self.db.query(UserRole).filter(UserRole.role_id.in_(ids)).delete(synchronize_session=False)
        self.db.query(RoleResource).filter(RoleResource.role_id.in_(ids)).delete(synchronize_session=False)
        self.db.query(RoleMenu).filter(RoleMenu.role_id.in_(ids)).delete(synchronize_session=False)
        self.db.query(Role).filter(Role.id.in_(ids)).delete(synchronize_session=False)
        self.db.commit()


from app.core.exceptions import BizException
