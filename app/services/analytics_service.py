from typing import Dict, List
from app.database.supabase_client import supabase
from collections import Counter

class AnalyticsService:
    async def get_club_analytics(self, club_id: str) -> Dict:
        try:
            # Get data from Supabase
            tasks_response = supabase.client.table("tasks").select("*").eq("club_id", club_id).execute()
            members_response = supabase.client.table("club_members").select(
                "user:users(id, name, skills)"
            ).eq("club_id", club_id).execute()
            
            tasks_data = tasks_response.data if tasks_response.data else []
            members_data = members_response.data if members_response.data else []
            
            # Calculate metrics
            completion_rate = self._calculate_completion_rate(tasks_data)
            participation_rate = self._calculate_participation_rate(members_data, tasks_data)
            skill_distribution = self._analyze_skills_distribution(members_data)
            
            return {
                "completion_rate": completion_rate,
                "participation_rate": participation_rate,
                "skill_distribution": skill_distribution,
                "active_members": len(members_data),
                "total_tasks": len(tasks_data)
            }
        except Exception as e:
            print(f"Analytics error: {e}")
            return {
                "completion_rate": 0.0,
                "participation_rate": 0.0,
                "skill_distribution": {},
                "active_members": 0,
                "total_tasks": 0
            }
    
    def _calculate_completion_rate(self, tasks: List[Dict]) -> float:
        if not tasks:
            return 0.0
        completed_tasks = [task for task in tasks if task.get('status') == 'completed']
        return len(completed_tasks) / len(tasks)
    
    def _calculate_participation_rate(self, members: List[Dict], tasks: List[Dict]) -> float:
        if not members or not tasks:
            return 0.0
        
        # Count members who have at least one task assigned
        members_with_tasks = set()
        for task in tasks:
            assigned_to = task.get('assigned_to')
            if assigned_to:
                members_with_tasks.add(assigned_to)
        
        return len(members_with_tasks) / len(members) if members else 0.0
    
    def _analyze_skills_distribution(self, members: List[Dict]) -> Dict:
        all_skills = []
        for member in members:
            user = member.get('user', {})
            if user and isinstance(user, dict):
                skills = user.get('skills', [])
                if isinstance(skills, list):
                    all_skills.extend(skills)
        
        return dict(Counter(all_skills))

analytics_service = AnalyticsService()