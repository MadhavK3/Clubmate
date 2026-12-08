from typing import Optional
from supabase import create_client, Client
from app.config import settings


class SupabaseClient:
    def __init__(self):
        self._client: Optional[Client] = None
        if settings.supabase_url and settings.supabase_key:
            self._client = create_client(
                settings.supabase_url,
                settings.supabase_key,
            )

    @property
    def client(self) -> Client:
        if self._client is None:
            if not settings.supabase_url or not settings.supabase_key:
                raise RuntimeError(
                    "Supabase is not configured. Set SUPABASE_URL and SUPABASE_KEY."
                )
            self._client = create_client(
                settings.supabase_url,
                settings.supabase_key,
            )
        return self._client

    def get_user(self, jwt_token: str):
        """Verify a JWT token and return the user. This is synchronous in supabase-py v2."""
        return self.client.auth.get_user(jwt_token)

    def sign_up(self, email: str, password: str, user_data: dict):
        """Register a new user via Supabase Auth. Synchronous in supabase-py v2."""
        return self.client.auth.sign_up(
            {
                "email": email,
                "password": password,
                "options": {"data": user_data},
            }
        )

    def sign_in(self, email: str, password: str):
        """Sign in with email/password. Synchronous in supabase-py v2."""
        return self.client.auth.sign_in_with_password(
            {"email": email, "password": password}
        )


supabase = SupabaseClient()