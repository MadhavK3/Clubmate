from pydantic_settings import BaseSettings, SettingsConfigDict
from typing import Optional, List


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8")

    supabase_url: str = ""
    supabase_key: str = ""
    gemini_api_key: str = ""
    database_url: Optional[str] = None
    supabase_jwt_secret: Optional[str] = None
    allowed_origins: str = "*"  # Comma-separated list, e.g. "http://localhost:3000,https://myapp.com"

    @property
    def cors_origins(self) -> List[str]:
        """Parse comma-separated origins into a list."""
        if self.allowed_origins.strip() == "*":
            return ["*"]
        return [o.strip() for o in self.allowed_origins.split(",") if o.strip()]


settings = Settings()