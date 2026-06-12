import redis.asyncio as aioredis
from app.config.settings import settings

redis_client = aioredis.Redis(
    host=settings.REDIS_HOST,
    port=settings.REDIS_PORT,
    password=settings.REDIS_PASSWORD or None,
    db=settings.REDIS_DB,
    decode_responses=True,
    protocol=2,
)


async def get_redis():
    return redis_client


redis_client_sync = None


def get_redis_sync():
    global redis_client_sync
    if redis_client_sync is None:
        redis_client_sync = __import__("redis").Redis(
            host=settings.REDIS_HOST,
            port=settings.REDIS_PORT,
            password=settings.REDIS_PASSWORD or None,
            db=settings.REDIS_DB,
            decode_responses=True,
            protocol=2,
        )
    return redis_client_sync
