import os
import asyncio
from supabase import create_client, Client
from app.config import settings

class SupabaseClient:
    def __init__(self):
        self.client: Client = create_client(
            settings.supabase_url,
            settings.supabase_key
        )
    
    def get_user(self, jwt_token: str):
        try:
            return self.client.auth.get_user(jwt_token)
        except Exception as e:
            print(f"Error getting user: {e}")
            return None
    
    def sign_up(self, email: str, password: str, user_data: dict):
        try:
            return self.client.auth.sign_up({
                "email": email,
                "password": password,
                "options": {
                    "data": user_data
                }
            })
        except Exception as e:
            print(f"Error signing up: {e}")
            return None

supabase = SupabaseClient()