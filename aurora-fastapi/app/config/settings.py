from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    APP_NAME: str = "aurora"
    APP_VERSION: str = "0.1.0"
    DEBUG: bool = False

    MYSQL_HOST: str = "localhost"
    MYSQL_PORT: int = 3306
    MYSQL_USER: str = "root"
    MYSQL_PASSWORD: str = "123456"
    MYSQL_DATABASE: str = "aurora"
    DATABASE_URL: Optional[str] = None

    REDIS_HOST: str = "localhost"
    REDIS_PORT: int = 6379
    REDIS_PASSWORD: Optional[str] = None
    REDIS_DB: int = 0

    OSS_ENDPOINT: str = "oss-cn-hangzhou.aliyuncs.com"
    OSS_ACCESS_KEY_ID: str = ""
    OSS_ACCESS_KEY_SECRET: str = ""
    OSS_BUCKET_NAME: str = "lee04"
    OSS_REGION: str = "cn-hangzhou"

    OCR_ENDPOINT: str = "ocr-api.cn-hangzhou.aliyuncs.com"
    OCR_ACCESS_KEY_ID: str = ""
    OCR_ACCESS_KEY_SECRET: str = ""

    JWT_SECRET: str = "aurora-jwt-secret-key"
    JWT_EXPIRE_DAYS: int = 7

    UPLOAD_MODE: str = "oss"

    MAIL_HOST: str = "smtp.qq.com"
    MAIL_PORT: int = 587
    MAIL_USERNAME: str = ""
    MAIL_PASSWORD: str = ""
    MAIL_FROM: str = ""

    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"


settings = Settings()
