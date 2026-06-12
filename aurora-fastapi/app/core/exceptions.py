from app.core.enums import StatusCodeEnum


class BizException(Exception):
    def __init__(self, message: str = None, code: int = None):
        if message is None:
            message = StatusCodeEnum.FAIL.desc
        if code is None:
            code = StatusCodeEnum.FAIL.code
        self.code = code
        self.message = message
        super().__init__(self.message)

    @classmethod
    def from_enum(cls, enum: StatusCodeEnum):
        return cls(message=enum.desc, code=enum.code)


class TaskException(Exception):
    def __init__(self, msg: str, code: str = "UNKNOWN"):
        self.msg = msg
        self.code = code
        super().__init__(self.msg)
