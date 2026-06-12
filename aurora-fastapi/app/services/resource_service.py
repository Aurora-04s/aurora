from typing import List

from sqlalchemy.orm import Session

from app.models.resource import Resource, RoleResource
from app.schemas.common import ConditionVO
from app.schemas.resource import ResourceDTO, ResourceVO
from app.schemas.menu import LabelOptionDTO


class ResourceService:
    def __init__(self, db: Session):
        self.db = db

    def list_resources(self, condition: ConditionVO) -> List[ResourceDTO]:
        query = self.db.query(Resource)
        if condition.keywords:
            query = query.filter(Resource.resource_name.like(f"%{condition.keywords}%"))
        resources = query.order_by(Resource.id.asc()).all()
        parent_map = {}
        for r in resources:
            if r.parent_id is None:
                parent_map[r.id] = ResourceDTO(
                    id=r.id,
                    resource_name=r.resource_name,
                    url=r.url,
                    request_method=r.request_method,
                    parent_id=r.parent_id,
                    is_anonymous=r.is_anonymous,
                    create_time=r.create_time,
                    children=[],
                )
        result = []
        for r in resources:
            if r.parent_id is not None and r.parent_id in parent_map:
                child = ResourceDTO(
                    id=r.id,
                    resource_name=r.resource_name,
                    url=r.url,
                    request_method=r.request_method,
                    parent_id=r.parent_id,
                    is_anonymous=r.is_anonymous,
                    create_time=r.create_time,
                )
                parent_map[r.parent_id].children.append(child)
            elif r.parent_id is None:
                result.append(parent_map[r.id])
        return result

    def save_or_update_resource(self, vo: ResourceVO):
        if vo.id:
            res = self.db.query(Resource).filter(Resource.id == vo.id).first()
            if not res:
                raise BizException("资源不存在")
            res.resource_name = vo.resource_name
            res.url = vo.url
            res.request_method = vo.request_method
            res.parent_id = vo.parent_id
            res.is_anonymous = vo.is_anonymous
        else:
            res = Resource(
                resource_name=vo.resource_name,
                url=vo.url,
                request_method=vo.request_method,
                parent_id=vo.parent_id,
                is_anonymous=vo.is_anonymous,
            )
            self.db.add(res)
        self.db.commit()

    def delete_resource(self, resource_id: int):
        self.db.query(RoleResource).filter(RoleResource.resource_id == resource_id).delete(synchronize_session=False)
        self.db.query(Resource).filter(Resource.parent_id == resource_id).delete(synchronize_session=False)
        self.db.query(Resource).filter(Resource.id == resource_id).delete(synchronize_session=False)
        self.db.commit()

    def list_resource_option(self) -> List[LabelOptionDTO]:
        resources = self.db.query(Resource).filter(Resource.parent_id.is_(None)).all()
        result = []
        for r in resources:
            children = self.db.query(Resource).filter(Resource.parent_id == r.id).all()
            result.append(LabelOptionDTO(
                id=r.id,
                label=r.resource_name,
                children=[LabelOptionDTO(id=c.id, label=c.resource_name) for c in children],
            ))
        return result


from app.core.exceptions import BizException
