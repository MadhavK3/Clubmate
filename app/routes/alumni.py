from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user, require_roles
from app.database.supabase_client import supabase
from app.schemas.requests import AlumniConnectionCreate

router = APIRouter()


@router.get("/mentors")
async def get_alumni_mentors(current_user=Depends(get_current_user)):
    try:
        response = (
            supabase.client.table("alumni_mentors")
            .select("*")
            .eq("is_available", True)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/connect")
async def request_alumni_connection(
    request_data: AlumniConnectionCreate,
    current_user=Depends(get_current_user),
):
    try:
        data = request_data.model_dump()
        data["student_id"] = current_user.id
        data["status"] = "pending"

        response = (
            supabase.client.table("alumni_connections").insert(data).execute()
        )
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/connections")
async def get_alumni_connections(current_user=Depends(get_current_user)):
    try:
        response = (
            supabase.client.table("alumni_connections")
            .select("*")
            .eq("student_id", current_user.id)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.put("/connections/{connection_id}")
async def update_connection_status(
    connection_id: str,
    status_data: dict,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("alumni_connections")
            .update(status_data)
            .eq("id", connection_id)
            .execute()
        )
        if not response.data:
            raise HTTPException(status_code=404, detail="Connection not found")
        return response.data[0]
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# Seed endpoint — admin-only
@router.post("/seed-mentors")
async def seed_alumni_mentors(
    current_user=Depends(require_roles(["admin"])),
):
    """Seed demo alumni mentors. Admin only."""
    try:
        mentors_data = [
            {
                "name": "Sarah Johnson",
                "email": "sarah.johnson@techcorp.com",
                "company": "TechCorp",
                "position": "Senior Software Engineer",
                "skills": ["Python", "Machine Learning", "Data Science"],
                "bio": "Passionate about AI and machine learning. 5+ years experience.",
                "linkedin": "https://linkedin.com/in/sarahjohnson",
                "graduation_year": 2018,
                "is_available": True,
            },
            {
                "name": "Michael Chen",
                "email": "michael.chen@startup.io",
                "company": "StartupIO",
                "position": "CTO & Co-founder",
                "skills": ["JavaScript", "React", "Node.js", "Startup"],
                "bio": "Serial entrepreneur and tech enthusiast.",
                "linkedin": "https://linkedin.com/in/michaelchen",
                "graduation_year": 2016,
                "is_available": True,
            },
            {
                "name": "Emily Rodriguez",
                "email": "emily.rodriguez@designco.com",
                "company": "DesignCo",
                "position": "Lead UX Designer",
                "skills": ["UI/UX Design", "Figma", "User Research"],
                "bio": "Designer creating user-centered experiences.",
                "linkedin": "https://linkedin.com/in/emilyrodriguez",
                "graduation_year": 2019,
                "is_available": True,
            },
            {
                "name": "David Kim",
                "email": "david.kim@financebank.com",
                "company": "FinanceBank",
                "position": "Investment Analyst",
                "skills": ["Finance", "Investment", "Analytics", "Python"],
                "bio": "Finance professional with fintech expertise.",
                "linkedin": "https://linkedin.com/in/davidkim",
                "graduation_year": 2017,
                "is_available": True,
            },
        ]

        for mentor in mentors_data:
            supabase.client.table("alumni_mentors").insert(mentor).execute()

        return {
            "message": "Alumni mentors seeded successfully",
            "count": len(mentors_data),
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
