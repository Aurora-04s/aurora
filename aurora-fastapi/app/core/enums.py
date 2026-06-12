from enum import Enum


class ArticleStatusEnum(Enum):
    PUBLIC = 1
    SECRET = 2
    DRAFT = 3


class CommentTypeEnum(Enum):
    ARTICLE = 1
    MESSAGE = 2
    ABOUT = 3
    LINK = 4
    TALK = 5

    @staticmethod
    def get_path(ctype: int) -> str:
        paths = {
            1: "/articles/",
            2: "/message/",
            3: "/about/",
            4: "/friends/",
            5: "/talks/",
        }
        return paths.get(ctype, "/")


class LoginTypeEnum(Enum):
    EMAIL = 1


class TalkStatusEnum(Enum):
    PUBLIC = 1
    SECRET = 2


class PhotoAlbumStatusEnum(Enum):
    PUBLIC = 1
    SECRET = 2


class UploadModeEnum(Enum):
    OSS = "oss"


class FilePathEnum(Enum):
    AVATAR = "aurora/avatar/"
    ARTICLE = "aurora/articles/"
    VOICE = "aurora/voice/"
    PHOTO = "aurora/photos/"
    CONFIG = "aurora/config/"
    TALK = "aurora/talks/"
    MD = "aurora/markdown/"


class FileExtEnum(Enum):
    JPG = ".jpg"
    PNG = ".png"
    JPEG = ".jpeg"
    MD = ".md"
    TXT = ".txt"


class JobStatusEnum(Enum):
    NORMAL = 1
    PAUSE = 0


class SearchModeEnum(Enum):
    MYSQL = "mysql"


class UserAreaTypeEnum(Enum):
    USER = 1
    VISITOR = 2


class StatusCodeEnum(Enum):
    SUCCESS = (20000, "操作成功")
    NO_LOGIN = (40001, "用户未登录")
    AUTHORIZED = (40300, "没有操作权限")
    SYSTEM_ERROR = (50000, "系统异常")
    FAIL = (51000, "操作失败")
    VALID_ERROR = (52000, "参数格式不正确")
    USERNAME_EXIST = (52001, "用户名已存在")
    USERNAME_NOT_EXIST = (52002, "用户名不存在")
    ARTICLE_ACCESS_FAIL = (52003, "文章密码认证未通过")

    @property
    def code(self):
        return self.value[0]

    @property
    def desc(self):
        return self.value[1]


class RoleEnum(Enum):
    ADMIN = (1, "管理员", "admin")
    USER = (2, "用户", "user")
    TEST = (3, "测试", "test")

    @property
    def role_id(self):
        return self.value[0]

    @property
    def name(self):
        return self.value[1]

    @property
    def label(self):
        return self.value[2]
