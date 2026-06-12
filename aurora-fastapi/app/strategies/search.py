from typing import List, Optional

from app.schemas.article import ArticleSearchDTO


class SearchStrategy:
    def search(self, keywords: str) -> List[ArticleSearchDTO]:
        raise NotImplementedError


class MySQLSearchStrategy(SearchStrategy):
    def __init__(self, db=None):
        self.db = db

    def search(self, keywords: str) -> List[ArticleSearchDTO]:
        if not self.db:
            return []
        from app.models.article import Article
        articles = self.db.query(Article).filter(
            Article.is_delete == 0,
            Article.status.in_([1, 2]),
            Article.article_title.like(f"%{keywords}%"),
        ).limit(20).all()
        return [
            ArticleSearchDTO(
                id=a.id,
                article_title=a.article_title,
                article_content=(a.article_content or "")[:200],
            )
            for a in articles
        ]


class ESSearchStrategy(SearchStrategy):
    def __init__(self):
        self.es = None

    def search(self, keywords: str) -> List[ArticleSearchDTO]:
        return []
