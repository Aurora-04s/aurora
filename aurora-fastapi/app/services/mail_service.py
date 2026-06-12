import smtplib
from email.mime.text import MIMEText
from app.config.settings import settings


class MailService:
    def __init__(self):
        self.host = settings.MAIL_HOST
        self.port = settings.MAIL_PORT
        self.username = settings.MAIL_USERNAME
        self.password = settings.MAIL_PASSWORD
        self.from_addr = settings.MAIL_FROM or settings.MAIL_USERNAME

    def send(self, to: str, subject: str, body: str):
        msg = MIMEText(body, "plain", "utf-8")
        msg["Subject"] = subject
        msg["From"] = self.from_addr
        msg["To"] = to
        try:
            with smtplib.SMTP(self.host, self.port) as server:
                server.starttls()
                server.login(self.username, self.password)
                server.sendmail(self.from_addr, [to], msg.as_string())
        except Exception as e:
            print(f"Mail send error: {e}")
            raise


def get_mail_service() -> MailService:
    return MailService()
