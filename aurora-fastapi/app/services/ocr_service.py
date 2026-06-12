import base64
import json

from aliyunsdkcore.client import AcsClient
from aliyunsdkcore.request import CommonRequest

from app.config.settings import settings


class OcrService:
    def __init__(self):
        cred_key = settings.OCR_ACCESS_KEY_ID or settings.OSS_ACCESS_KEY_ID
        cred_secret = settings.OCR_ACCESS_KEY_SECRET or settings.OSS_ACCESS_KEY_SECRET
        self.client = AcsClient(cred_key, cred_secret, "cn-hangzhou")

    def recognize(self, image_bytes: bytes) -> str:
        req = CommonRequest()
        req.set_domain(settings.OCR_ENDPOINT)
        req.set_version("2021-07-07")
        req.set_action_name("RecognizeGeneral")
        req.set_method("POST")
        req.set_accept_format("json")
        req.set_protocol_type("https")

        req.set_content_type("application/octet-stream")
        req.set_content(image_bytes)

        resp = self.client.do_action_with_exception(req)
        data = json.loads(resp)
        data_obj = json.loads(data["Data"])
        return data_obj.get("content", "")
