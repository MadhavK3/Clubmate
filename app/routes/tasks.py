from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.services.ai_service import ai_service
from app.database.supabase_client import supabase
from app.services.analytics_service import analytics_service

router = APIRouter()

@router.get("/{club_id}/recommendations")
async def get_ai_recommendations(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        recommendations = await ai_service.get_task_recommendations(
            current_user.id, club_id
        )
        return {"recommendations": recommendations}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.post("/{club_id}/tasks")
async def create_task(
    club_id: str,
    task_data: dict,
    current_user: dict = Depends(get_current_user)
):
    try:
        task_data["club_id"] = club_id
        task_data["created_by"] = current_user.id
        task_data["status"] = "pending"
        
        response = supabase.client.table("tasks").insert(task_data).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}/tasks")
async def get_tasks(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("tasks").select("*").eq("club_id", club_id).execute()
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}/analytics")
async def get_club_analytics(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        analytics = await analytics_service.get_club_analytics(club_id)
        return analytics
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.put("/{club_id}/tasks/{task_id}")
async def update_task(
    club_id: str,
    task_id: str,
    task_data: dict,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("tasks").update(task_data).eq("id", task_id).eq("club_id", club_id).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))