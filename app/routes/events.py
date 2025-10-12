from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user, require_roles
from app.database.supabase_client import supabase
from app.services.ai_service import ai_service
from app.services.analytics_service import analytics_service
from datetime import datetime
from typing import List, Dict, Any

router = APIRouter()

# Events endpoints
@router.post("/{club_id}")
async def create_event(
    club_id: str,
    event_data: dict,
    current_user: dict = Depends(get_current_user)
):
    try:
        event_data["club_id"] = club_id
        event_data["created_by"] = current_user.id
        event_data["status"] = "upcoming"
        event_data["attendees"] = 0
        
        response = supabase.client.table("events").insert(event_data).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}")
async def get_events(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("events").select("*").eq("club_id", club_id).execute()
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.put("/{club_id}/{event_id}")
async def update_event(
    club_id: str,
    event_id: str,
    event_data: dict,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("events").update(event_data).eq("id", event_id).eq("club_id", club_id).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.delete("/{club_id}/{event_id}")
async def delete_event(
    club_id: str,
    event_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        supabase.client.table("events").delete().eq("id", event_id).eq("club_id", club_id).execute()
        return {"message": "Event deleted successfully"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# AI Event Suggestions
@router.get("/{club_id}/ai-suggestions")
async def get_ai_event_suggestions(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Get club and user data for AI suggestions
        club_response = supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        user_response = supabase.client.table("users").select("*").eq("id", current_user.id).execute()
        
        if not club_response.data or not user_response.data:
            raise HTTPException(status_code=404, detail="Club or user not found")
        
        club_data = club_response.data[0]
        user_data = user_response.data[0]
        
        # Generate AI suggestions (placeholder for now)
        suggestions = [
            {
                "title": "AI & Machine Learning Workshop",
                "description": "Hands-on workshop covering the latest AI trends and practical applications",
                "category": "Workshop",
                "estimated_attendance": 50,
                "difficulty": "Intermediate"
            },
            {
                "title": "Startup Pitch Competition",
                "description": "Competition for students to pitch their innovative business ideas",
                "category": "Competition",
                "estimated_attendance": 30,
                "difficulty": "Beginner"
            },
            {
                "title": "Networking Mixer with Alumni",
                "description": "Connect with successful alumni and industry professionals",
                "category": "Networking",
                "estimated_attendance": 75,
                "difficulty": "All Levels"
            }
        ]
        
        return {"suggestions": suggestions}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
