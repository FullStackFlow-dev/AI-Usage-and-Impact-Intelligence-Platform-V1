from sqlalchemy import create_engine, text
from ai_impact.config import settings

engine = create_engine(settings.database_url, pool_pre_ping=True)


def check_connection() -> bool:
    with engine.connect() as connection:
        return connection.execute(text("SELECT 1")).scalar_one() == 1
