import google.generativeai as genai
from app.config import settings
from typing import List, Dict, Any
import json
from app.database.supabase_client import supabase

class AIService:
    def __init__(self):
        genai.configure(api_key=settings.gemini_api_key)
        self.model = genai.GenerativeModel('gemini-pro')
    
    async def get_task_recommendations(self, user_id: str, club_id: str) -> List[Dict]:
        # Get user and club data from Supabase
        user_data = await self._get_user_data(user_id)
        club_data = await self._get_club_data(club_id)
        
        prompt = f"""
        Based on this user profile and club context, suggest 3-5 relevant tasks:
        
        User: {user_data.get('name', 'N/A')}
        Skills: {', '.join(user_data.get('skills', []))}
        Club: {club_data.get('name', 'N/A')}
        Club Description: {club_data.get('description', '')}
        
        Return ONLY valid JSON in this format:
        {{
            "tasks": [
                {{
                    "title": "Task title",
                    "description": "Task description",
                    "skills_required": ["skill1", "skill2"],
                    "estimated_duration": "2 hours"
                }}
            ]
        }}
        """
        
        try:
            response = self.model.generate_content(prompt)
            # Extract JSON from response
            json_str = response.text.strip()
            if '```json' in json_str:
                json_str = json_str.split('```json')[1].split('```')[0]
            elif '```' in json_str:
                json_str = json_str.split('```')[1].split('```')[0]
                
            result = json.loads(json_str)
            return result.get('tasks', [])
        except Exception as e:
            print(f"Gemini API error: {e}")
            return []
    
    async def optimize_workload(self, tasks: List[Dict], members: List[Dict]) -> Dict:
        prompt = f"""
        Optimize workload distribution among these members:
        
        Tasks: {json.dumps(tasks, indent=2)}
        Members: {json.dumps([{'name': m.get('name', 'N/A'), 'skills': m.get('skills', [])} for m in members], indent=2)}
        
        Return optimized assignment with reasoning.
        """
        
        response = self.model.generate_content(prompt)
        return {"assignment": response.text}
    
    async def _get_user_data(self, user_id: str) -> Dict:
        # TODO: Replace mock data with actual Supabase call
        response = supabase.client.table("users").select("*").eq("id", user_id).execute()
        if response.data:
            return response.data[0]
        return {}
    
    async def _get_club_data(self, club_id: str) -> Dict:
        # TODO: Replace mock data with actual Supabase call
        response = supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        if response.data:
            return response.data[0]
        return {}

ai_service = AIService()