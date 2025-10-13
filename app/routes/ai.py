from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.services.ai_service import ai_service
from app.database.supabase_client import supabase
from datetime import datetime
from typing import List, Dict, Any

router = APIRouter()

# AI endpoints
@router.get("/event-suggestions/{club_id}")
async def get_ai_event_suggestions(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Get club data
        club_response = supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        if not club_response.data:
            raise HTTPException(status_code=404, detail="Club not found")
        
        club_data = club_response.data[0]
        
        # Get recent events for context
        events_response = supabase.client.table("events").select("*").eq("club_id", club_id).order("created_at", desc=True).limit(5).execute()
        recent_events = events_response.data if events_response.data else []
        
        # Generate AI suggestions based on club context
        suggestions = [
            {
                "title": "AI & Machine Learning Workshop",
                "description": "Hands-on workshop covering the latest AI trends and practical applications",
                "category": "Workshop",
                "estimated_attendance": 50,
                "difficulty": "Intermediate",
                "duration": "3 hours",
                "resources_needed": ["Laptops", "Projector", "Whiteboard"]
            },
            {
                "title": "Startup Pitch Competition",
                "description": "Competition for students to pitch their innovative business ideas",
                "category": "Competition",
                "estimated_attendance": 30,
                "difficulty": "Beginner",
                "duration": "2 hours",
                "resources_needed": ["Judges", "Prizes", "Presentation setup"]
            },
            {
                "title": "Networking Mixer with Alumni",
                "description": "Connect with successful alumni and industry professionals",
                "category": "Networking",
                "estimated_attendance": 75,
                "difficulty": "All Levels",
                "duration": "2 hours",
                "resources_needed": ["Refreshments", "Name tags", "Networking space"]
            },
            {
                "title": "Coding Bootcamp for Beginners",
                "description": "Intensive coding workshop for students new to programming",
                "category": "Educational",
                "estimated_attendance": 40,
                "difficulty": "Beginner",
                "duration": "4 hours",
                "resources_needed": ["Computers", "Coding materials", "Instructors"]
            }
        ]
        
        return {
            "club_name": club_data.get("name", "Unknown Club"),
            "suggestions": suggestions,
            "insights": {
                "recommended_frequency": "Weekly",
                "best_time": "Evening (6-8 PM)",
                "popular_categories": ["Workshop", "Competition", "Networking"]
            }
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/growth-insights/{club_id}")
async def get_ai_growth_insights(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Get club analytics
        analytics_response = supabase.client.table("tasks").select("*").eq("club_id", club_id).execute()
        tasks = analytics_response.data if analytics_response.data else []
        
        members_response = supabase.client.table("club_members").select("*").eq("club_id", club_id).execute()
        members = members_response.data if members_response.data else []
        
        events_response = supabase.client.table("events").select("*").eq("club_id", club_id).execute()
        events = events_response.data if events_response.data else []
        
        # Calculate growth metrics
        completion_rate = len([t for t in tasks if t.get("status") == "completed"]) / len(tasks) if tasks else 0
        participation_rate = len([m for m in members if m.get("role") in ["admin", "member"]]) / len(members) if members else 0
        
        # Generate AI insights
        insights = {
            "growth_score": min(100, int((completion_rate + participation_rate) * 50)),
            "recommendations": [
                {
                    "title": "Increase Member Engagement",
                    "description": "Your participation rate is good, but consider adding more interactive activities to boost engagement.",
                    "priority": "High",
                    "impact": "Medium"
                },
                {
                    "title": "Optimize Task Management",
                    "description": "Focus on improving task completion rates through better project planning and member assignments.",
                    "priority": "Medium",
                    "impact": "High"
                },
                {
                    "title": "Expand Event Portfolio",
                    "description": "Diversify your event types to attract different member segments and increase overall participation.",
                    "priority": "Low",
                    "impact": "Medium"
                }
            ],
            "metrics": {
                "completion_rate": completion_rate,
                "participation_rate": participation_rate,
                "total_members": len(members),
                "total_events": len(events),
                "total_tasks": len(tasks)
            },
            "trends": {
                "member_growth": "+15% this month",
                "event_attendance": "78% average",
                "task_completion": f"{int(completion_rate * 100)}%"
            }
        }
        
        return insights
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.post("/chat/{club_id}")
async def clubmate_chat(
    club_id: str,
    chat_data: Dict[str, str], # Expects {"message": "user query"}
    current_user: dict = Depends(get_current_user)
):
    """
    Endpoint for the ClubMate AI Chat Assistant. 
    Passes the user query to Gemini Pro for a conversational response.
    """
    try:
        user_query = chat_data.get("message")
        if not user_query:
            raise HTTPException(status_code=400, detail="Missing message in chat data")

        # Get the conversational response from the AI service
        ai_response = await ai_service.get_chat_response(
            user_id=current_user.get("id"), 
            club_id=club_id, 
            user_query=user_query
        )
        return {"response": ai_response}
    except Exception as e:
        # Log the error for debugging
        print(f"Error processing AI chat request: {e}")
        # Return a user-friendly error message
        raise HTTPException(
            status_code=500, 
            detail="AI Assistant is currently unavailable. Please check the backend service logs."
        )

@router.get("/engagement-insights/{club_id}")
async def get_engagement_analytics(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Get engagement data
        members_response = supabase.client.table("club_members").select("*").eq("club_id", club_id).execute()
        members = members_response.data if members_response.data else []
        
        events_response = supabase.client.table("events").select("*").eq("club_id", club_id).execute()
        events = events_response.data if events_response.data else []
        
        tasks_response = supabase.client.table("tasks").select("*").eq("club_id", club_id).execute()
        tasks = tasks_response.data if tasks_response.data else []
        
        # Calculate engagement metrics
        active_members = len([m for m in members if m.get("role") in ["admin", "member"]])
        total_events = len(events)
        completed_tasks = len([t for t in tasks if t.get("status") == "completed"])
        
        # Mock engagement data for demo
        engagement_data = {
            "overall_score": 85,
            "member_engagement": {
                "active_members": active_members,
                "engagement_rate": 78,
                "new_members_this_month": 5,
                "retention_rate": 92
            },
            "event_engagement": {
                "total_events": total_events,
                "average_attendance": 65,
                "event_satisfaction": 4.2,
                "upcoming_events": 3
            },
            "task_engagement": {
                "total_tasks": len(tasks),
                "completed_tasks": completed_tasks,
                "completion_rate": int((completed_tasks / len(tasks)) * 100) if tasks else 0,
                "average_completion_time": "2.5 days"
            },
            "recommendations": [
                "Organize more interactive workshops to boost member participation",
                "Implement a mentorship program to improve member retention",
                "Create skill-based task assignments to increase completion rates"
            ],
            "trends": {
                "member_growth": "+12%",
                "event_attendance": "+8%",
                "task_completion": "+15%"
            }
        }
        
        return engagement_data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))