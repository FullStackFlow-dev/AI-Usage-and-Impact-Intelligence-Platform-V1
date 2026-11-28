from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_env: str = "local"
    app_log_level: str = "INFO"

    database_url: str = (
        "postgresql+psycopg://database_engineer:"
        "CHANGE_ME_LOCAL@localhost:5432/ai_impact"
    )

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )


settings = Settings()
