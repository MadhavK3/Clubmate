from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.schemas.requests import SkillsUpdate, SocialLinksUpdate
from app.schemas.user import UserResponse
from app.database.supabase_client import supabase

router = APIRouter()


@router.get("/profile")
async def get_user_profile(current_user=Depends(get_current_user)):
    try:
        response = (
            supabase.client.table("users")
            .select("*")
            .eq("id", current_user.id)
            .execute()
        )
        if not response.data:
            raise HTTPException(status_code=404, detail="User not found")
        return response.data[0]
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.patch("/skills")
async def update_skills(
    body: SkillsUpdate,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("users")
            .update({"skills": body.skills})
            .eq("id", current_user.id)
            .execute()
        )
        return {"message": "Skills updated successfully", "data": response.data}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.patch("/social-links")
async def update_social_links(
    body: SocialLinksUpdate,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("users")
            .update({"social_links": body.social_links})
            .eq("id", current_user.id)
            .execute()
        )
        return {"message": "Social links updated successfully", "data": response.data}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/clubs")
async def get_user_clubs(current_user=Depends(get_current_user)):
    try:
        response = (
            supabase.client.table("club_members")
            .select("role, joined_at, club:clubs(*)")
            .eq("user_id", current_user.id)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))