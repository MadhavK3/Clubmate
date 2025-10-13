from pydantic_settings import BaseSettings
from typing import Optional

class Settings(BaseSettings):
    supabase_url: str
    supabase_key: str
    gemini_api_key: str
    database_url: Optional[str] = None

    class Config:
        env_file = ".env"

settings = Settings()