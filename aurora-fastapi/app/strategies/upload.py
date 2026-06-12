import hashlib
import os

from fastapi import UploadFile
from app.config.settings import settings


class UploadStrategy:
    def upload_file(self, file: UploadFile, path: str) -> str:
        raise NotImplementedError

    def upload_bytes(self, filename: str, content: bytes, path: str) -> str:
        raise NotImplementedError


class OssUploadStrategy(UploadStrategy):
    def __init__(self):
        self.bucket = None
        self._init_bucket()

    def _init_bucket(self):
        try:
            import oss2
            auth = oss2.Auth(
                settings.OSS_ACCESS_KEY_ID,
                settings.OSS_ACCESS_KEY_SECRET,
            )
            self.bucket = oss2.Bucket(
                auth,
                f"https://{settings.OSS_ENDPOINT}",
                settings.OSS_BUCKET_NAME,
            )
        except Exception as e:
            print(f"OSS init warning: {e}")

    def upload_file(self, file: UploadFile, path: str) -> str:
        content = file.file.read()
        ext = os.path.splitext(file.filename or "file")[1] or ".jpg"
        md5 = hashlib.md5(content).hexdigest()
        object_name = f"{path}{md5}{ext}"
        if self.bucket:
            if not self.bucket.object_exists(object_name):
                self.bucket.put_object(object_name, content)
        return f"https://{settings.OSS_BUCKET_NAME}.{settings.OSS_ENDPOINT}/{object_name}"

    def upload_bytes(self, filename: str, content: bytes, path: str) -> str:
        ext = os.path.splitext(filename)[1] or ".md"
        md5 = hashlib.md5(content).hexdigest()
        object_name = f"{path}{md5}{ext}"
        if self.bucket:
            if not self.bucket.object_exists(object_name):
                self.bucket.put_object(object_name, content)
        return f"https://{settings.OSS_BUCKET_NAME}.{settings.OSS_ENDPOINT}/{object_name}"


def get_upload_strategy() -> UploadStrategy:
    return OssUploadStrategy()
