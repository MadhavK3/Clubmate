from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.services.ai_service import ai_service
from app.database.supabase_client import supabase
from app.services.analytics_service import analytics_service
from app.schemas.requests import TaskCreate, TaskUpdate

router = APIRouter()


@router.get("/{club_id}/recommendations")
async def get_ai_recommendations(
    club_id: str,
    current_user=Depends(get_current_user),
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
    task_data: TaskCreate,
    current_user=Depends(get_current_user),
):
    try:
        data = task_data.model_dump(exclude_none=True)
        if "due_date" in data:
            data["due_date"] = data["due_date"].isoformat()
        data["club_id"] = club_id
        data["created_by"] = current_user.id
        data["status"] = "pending"

        response = supabase.client.table("tasks").insert(data).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/{club_id}/tasks")
async def get_tasks(
    club_id: str,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("tasks")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/{club_id}/analytics")
async def get_club_analytics(
    club_id: str,
    current_user=Depends(get_current_user),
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
    task_data: TaskUpdate,
    current_user=Depends(get_current_user),
):
    try:
        data = task_data.model_dump(exclude_none=True)
        if "due_date" in data:
            data["due_date"] = data["due_date"].isoformat()
        response = (
            supabase.client.table("tasks")
            .update(data)
            .eq("id", task_id)
            .eq("club_id", club_id)
            .execute()
        )
        if not response.data:
            raise HTTPException(status_code=404, detail="Task not found")
        return response.data[0]
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))