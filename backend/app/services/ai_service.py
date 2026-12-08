import google.generativeai as genai
from app.config import settings
from typing import List, Dict
import json
import time
from app.database.supabase_client import supabase


class AIService:
    """Centralized AI service using Google Gemini."""

    # Simple in-memory cache: key -> (timestamp, data)
    _cache: Dict[str, tuple] = {}
    CACHE_TTL = 300  # 5 minutes

    def __init__(self):
        if settings.gemini_api_key:
            genai.configure(api_key=settings.gemini_api_key)
        # Prioritized model list for 2026 fallback
        self.model_names = [
            "gemini-3.1-flash-lite", # Best for RPM
            "gemini-3.1-flash",      # More powerful
            "gemini-1.5-flash",      # High-quota legacy backup
        ]
        self._models = (
            {name: genai.GenerativeModel(name) for name in self.model_names}
            if settings.gemini_api_key
            else {}
        )
        self.current_model_index = 0

    async def _generate_with_fallback(self, prompt: str) -> str:
        """Attempts generation with primary model, falling back on 429 errors."""
        if not self._models:
            raise RuntimeError("Gemini AI is not configured. Set GEMINI_API_KEY.")
        last_error = None
        
        # Try each model in sequence starting from the current index (or 0)
        for i in range(len(self.model_names)):
            idx = (self.current_model_index + i) % len(self.model_names)
            model_name = self.model_names[idx]
            model = self._models[model_name]
            
            try:
                response = await model.generate_content_async(prompt)
                self.current_model_index = idx # Stick with working model
                return response.text
            except Exception as e:
                last_error = e
                # If it's a rate limit error, try the next model
                if "429" in str(e) or "quota" in str(e).lower():
                    continue
                # For other errors (safety, etc.), return a clean message
                break
        
        raise last_error if last_error else Exception("All AI models failed")

    def _get_cached(self, key: str):
        """Return cached data if still fresh, else None."""
        if key in self._cache:
            ts, data = self._cache[key]
            if time.time() - ts < self.CACHE_TTL:
                return data
            del self._cache[key]
        return None

    def _set_cache(self, key: str, data):
        self._cache[key] = (time.time(), data)

    # ------------------------------------------------------------------
    # Task Recommendations
    # ------------------------------------------------------------------
    async def get_task_recommendations(
        self, user_id: str, club_id: str
    ) -> List[Dict]:
        cache_key = f"task_rec:{user_id}:{club_id}"
        cached = self._get_cached(cache_key)
        if cached is not None:
            return cached

        user_data = self._get_user_data(user_id)
        club_data = self._get_club_data(club_id)

        if not user_data or not club_data:
            return []

        prompt = f"""
        Based on this user profile and club context, suggest 3-5 relevant tasks.

        User: {user_data.get('name', 'N/A')}
        Skills: {', '.join(user_data.get('skills', []))}
        Club: {club_data.get('name', 'N/A')}
        Club Description: {club_data.get('description', '')}

        Return ONLY valid JSON in this exact format:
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
            # Use async version to avoid blocking the event loop
            json_str = (await self._generate_with_fallback(prompt)).strip()

            # Extract JSON from markdown fences if present
            if "```json" in json_str:
                json_str = json_str.split("```json")[1].split("```")[0]
            elif "```" in json_str:
                json_str = json_str.split("```")[1].split("```")[0]

            result = json.loads(json_str)
            suggestions = result.get("tasks", [])

            self._set_cache(cache_key, suggestions)
            return suggestions
        except Exception as e:
            print(f"Gemini API error (task recommendations): {e}")
            return []

    # ------------------------------------------------------------------
    # AI Chat (ClubMate Assistant)
    # ------------------------------------------------------------------
    async def get_chat_response(
        self, user_id: str, club_id: str, user_query: str
    ) -> str:
        """Generates a conversational response using Gemini."""
        try:
            user_data = self._get_user_data(user_id)
        except Exception:
            user_data = {
                "name": "Club Member",
                "role": "Member",
                "skills": [],
            }

        try:
            club_data = self._get_club_data(club_id)
        except Exception:
            club_data = {"name": "Club", "description": "A college club"}

        if not user_data:
            user_data = {"name": "Club Member", "role": "Member", "skills": []}
        if not club_data:
            club_data = {"name": "Club", "description": "A college club"}

        system_prompt = f"""
        You are ClubMate, an intelligent AI assistant for the '{club_data.get('name', 'Club')}' club.
        Your role is to help club members and leaders with club management, event planning, and engagement.
        Be helpful, professional, and concise.

        User context:
        - Name: {user_data.get('name', 'N/A')}
        - Role: {user_data.get('role', 'Member')}
        - Skills: {', '.join(user_data.get('skills', []))}
        - Club Description: {club_data.get('description', 'N/A')}

        User's query: "{user_query}"

        Provide a direct, actionable response. No JSON formatting — just conversational text.
        """

        try:
            ai_response = await self._generate_with_fallback(system_prompt)
            return ai_response
        except Exception as e:
            print(f"Gemini Chat API error: {e}")
            return "Sorry, I'm currently experiencing technical difficulties. Please try again later."

    # ------------------------------------------------------------------
    # Event Suggestions (using real AI)
    # ------------------------------------------------------------------
    async def get_event_suggestions(
        self, club_data: dict, recent_events: list
    ) -> List[Dict]:
        cache_key = f"event_sug:{club_data.get('id', '')}"
        cached = self._get_cached(cache_key)
        if cached is not None:
            return cached

        recent_titles = [e.get("title", "") for e in recent_events[:5]]

        prompt = f"""
        Suggest 4 unique event ideas for a college club.

        Club: {club_data.get('name', 'Unknown')}
        Description: {club_data.get('description', '')}
        Recent events (avoid repeats): {', '.join(recent_titles) if recent_titles else 'None yet'}

        Return ONLY valid JSON:
        {{
            "suggestions": [
                {{
                    "title": "Event title",
                    "description": "Brief description",
                    "category": "Workshop|Competition|Networking|Educational|Social",
                    "estimated_attendance": 40,
                    "difficulty": "Beginner|Intermediate|Advanced|All Levels",
                    "duration": "2 hours",
                    "resources_needed": ["item1", "item2"]
                }}
            ]
        }}
        """

        try:
            json_str = (await self._generate_with_fallback(prompt)).strip()
            if "```json" in json_str:
                json_str = json_str.split("```json")[1].split("```")[0]
            elif "```" in json_str:
                json_str = json_str.split("```")[1].split("```")[0]

            result = json.loads(json_str)
            suggestions = result.get("suggestions", [])
            self._set_cache(cache_key, suggestions)
            return suggestions
        except Exception as e:
            print(f"Gemini API error (event suggestions): {e}")
            # Fallback to static suggestions
            return [
                {
                    "title": "Technical Workshop",
                    "description": "Hands-on workshop on trending technologies",
                    "category": "Workshop",
                    "estimated_attendance": 40,
                    "difficulty": "Intermediate",
                    "duration": "3 hours",
                    "resources_needed": ["Laptops", "Projector"],
                },
                {
                    "title": "Networking Mixer",
                    "description": "Connect with peers and industry professionals",
                    "category": "Networking",
                    "estimated_attendance": 60,
                    "difficulty": "All Levels",
                    "duration": "2 hours",
                    "resources_needed": ["Refreshments", "Name tags"],
                },
            ]

    # ------------------------------------------------------------------
    # Workload Optimization
    # ------------------------------------------------------------------
    async def optimize_workload(
        self, tasks: List[Dict], members: List[Dict]
    ) -> Dict:
        prompt = f"""
        Optimize workload distribution among these members:

        Tasks: {json.dumps(tasks, indent=2)}
        Members: {json.dumps([{'name': m.get('name', 'N/A'), 'skills': m.get('skills', [])} for m in members], indent=2)}

        Return a brief assignment plan with reasoning.
        """

        try:
            response_text = await self._generate_with_fallback(prompt)
            return {"assignment": response_text}
        except Exception as e:
            print(f"Gemini API error (workload): {e}")
            return {"assignment": "Unable to generate workload optimization at this time."}

    # ------------------------------------------------------------------
    # Internal helpers (synchronous — supabase-py v2 is sync)
    # ------------------------------------------------------------------
    def _get_user_data(self, user_id: str) -> Dict:
        try:
            response = (
                supabase.client.table("users")
                .select("name, role, skills")
                .eq("id", user_id)
                .execute()
            )
            return response.data[0] if response.data else {}
        except Exception:
            return {}

    def _get_club_data(self, club_id: str) -> Dict:
        try:
            response = (
                supabase.client.table("clubs")
                .select("id, name, description")
                .eq("id", club_id)
                .execute()
            )
            return response.data[0] if response.data else {}
        except Exception:
            return {}


ai_service = AIService()