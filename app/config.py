from pydantic_settings import BaseSettings
from typing import Optional

class Settings(BaseSettings):
    supabase_url: str = "https://your-project.supabase.co"
    supabase_key: str = "your_supabase_anon_key"
    gemini_api_key: str = "your_gemini_api_key"
    database_url: Optional[str] = None
    
    class Config:
        env_file = ".env"

# Create settings instance with default values
try:
    settings = Settings()
except Exception as e:
    print(f"Warning: Could not load settings from environment: {e}")
    print("Using default values. Please create a .env file with your actual credentials.")
    settings = Settings(
        supabase_url="https://your-project.supabase.co",
        supabase_key="your_supabase_anon_key", 
        gemini_api_key="your_gemini_api_key"
    )