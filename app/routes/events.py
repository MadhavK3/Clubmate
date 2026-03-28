from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.database.supabase_client import supabase
from app.services.ai_service import ai_service
from app.schemas.requests import EventCreate, EventUpdate

router = APIRouter()


@router.post("/{club_id}")
async def create_event(
    club_id: str,
    event_data: EventCreate,
    current_user=Depends(get_current_user),
):
    try:
        data = event_data.model_dump(exclude_none=True)
        data["club_id"] = club_id
        data["created_by"] = current_user.id
        data["status"] = "upcoming"
        data["attendees"] = 0
        # Serialize datetime for Supabase
        if "date" in data:
            data["date"] = data["date"].isoformat()

        response = supabase.client.table("events").insert(data).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/{club_id}")
async def get_events(
    club_id: str,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("events")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.put("/{club_id}/{event_id}")
async def update_event(
    club_id: str,
    event_id: str,
    event_data: EventUpdate,
    current_user=Depends(get_current_user),
):
    try:
        data = event_data.model_dump(exclude_none=True)
        if "date" in data:
            data["date"] = data["date"].isoformat()

        response = (
            supabase.client.table("events")
            .update(data)
            .eq("id", event_id)
            .eq("club_id", club_id)
            .execute()
        )
        if not response.data:
            raise HTTPException(status_code=404, detail="Event not found")
        return response.data[0]
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.delete("/{club_id}/{event_id}")
async def delete_event(
    club_id: str,
    event_id: str,
    current_user=Depends(get_current_user),
):
    try:
        supabase.client.table("events").delete().eq("id", event_id).eq(
            "club_id", club_id
        ).execute()
        return {"message": "Event deleted successfully"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/{club_id}/ai-suggestions")
async def get_ai_event_suggestions(
    club_id: str,
    current_user=Depends(get_current_user),
):
    """Get AI-powered event suggestions using Gemini."""
    try:
        club_response = (
            supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        )
        if not club_response.data:
            raise HTTPException(status_code=404, detail="Club not found")

        club_data = club_response.data[0]

        events_response = (
            supabase.client.table("events")
            .select("title")
            .eq("club_id", club_id)
            .order("created_at", desc=True)
            .limit(5)
            .execute()
        )
        recent_events = events_response.data if events_response.data else []

        # Actually call Gemini via the AI service
        suggestions = await ai_service.get_event_suggestions(club_data, recent_events)

        return {"suggestions": suggestions}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
