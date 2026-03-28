from supabase import create_client, Client
from app.config import settings


class SupabaseClient:
    def __init__(self):
        self.client: Client = create_client(
            settings.supabase_url,
            settings.supabase_key,
        )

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