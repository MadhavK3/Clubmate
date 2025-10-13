import google.generativeai as genai
from app.config import settings
from typing import List, Dict, Any
import json
from app.database.supabase_client import supabase

class AIService:
    def __init__(self):
        # NOTE: Make sure settings.gemini_api_key is set correctly in .env
        genai.configure(api_key=settings.gemini_api_key)
        self.model = genai.GenerativeModel('gemini-pro')
    
    async def get_task_recommendations(self, user_id: str, club_id: str) -> List[Dict]:
        # Get user and club data from Supabase
        user_response = supabase.client.table("users").select("*").eq("id", user_id).execute()
        if not user_response.data:
            return []
        user_data = user_response.data[0]

        club_response = supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        if not club_response.data:
            return []
        club_data = club_response.data[0]
        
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
            
            # Store suggestions in the database
            suggestions = result.get('tasks', [])
            for suggestion in suggestions:
                suggestion['user_id'] = user_id
                suggestion['club_id'] = club_id
                # NOTE: Ensure you have an 'ai_suggestions' table in Supabase
                supabase.client.table('ai_suggestions').insert(suggestion).execute()

            return suggestions
        except Exception as e:
            print(f"Gemini API error: {e}")
            return []
    
    async def get_chat_response(self, user_id: str, club_id: str, user_query: str) -> str:
        """Generates a conversational response using Gemini Pro."""
        # --- TEST START: Fetch data or use mock if retrieval fails to ensure system context is passed ---
        try:
            user_data = await self._get_user_data(user_id)
        except:
            user_data = {"name": "Test User", "role": "Member", "skills": ["Flutter", "Leadership"]}

        try:
            club_data = await self._get_club_data(club_id)
        except:
            club_data = {"name": "Test Club", "description": "Technology and Design Club"}
        # --- TEST END ---

        system_prompt = f"""
        You are ClubMate, an intelligent AI assistant for the '{club_data.get('name', 'Club')}' club. 
        Your role is to help club members and leaders with club management, event planning, and engagement. 
        Be helpful, professional, and concise.

        Here is the user's profile for context:
        - Name: {user_data.get('name', 'N/A')}
        - Role: {user_data.get('role', 'Member')}
        - Skills: {', '.join(user_data.get('skills', []))}
        - Club Description: {club_data.get('description', 'N/A')}
        
        The user's query is: "{user_query}"

        Provide a response that directly addresses the query. If the query is about planning, suggest actionable steps.
        Do NOT include any external formatting like JSON, just the conversational response.
        """
        
        try:
            response = self.model.generate_content(system_prompt)
            return response.text
        except Exception as e:
            print(f"Gemini Chat API error: {e}")
            return "Sorry, I'm currently experiencing technical difficulties. Please try again later."
    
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
        response = supabase.client.table("users").select("name, role, skills").eq("id", user_id).execute()
        if response.data:
            return response.data[0]
        return {}
    
    async def _get_club_data(self, club_id: str) -> Dict:
        response = supabase.client.table("clubs").select("name, description").eq("id", club_id).execute()
        if response.data:
            return response.data[0]
        return {}

ai_service = AIService()