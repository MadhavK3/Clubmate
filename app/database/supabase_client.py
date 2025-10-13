import os
from supabase import create_client, Client
from app.config import settings

class SupabaseClient:
    def __init__(self):
        self.client: Client = create_client(
            settings.supabase_url,
            settings.supabase_key
        )
    
    async def get_user(self, jwt_token: str):
        return self.client.auth.get_user(jwt_token)
    
    async def sign_up(self, email: str, password: str, user_data: dict):
        return self.client.auth.sign_up({
            "email": email,
            "password": password,
            "options": {
                "data": user_data
            }
        })

supabase = SupabaseClient()