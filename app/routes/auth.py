from fastapi import APIRouter, HTTPException
from app.database.supabase_client import supabase
from app.schemas.user import UserCreate, UserResponse, UserLogin

router = APIRouter()


@router.post("/signup")
async def signup(user_data: UserCreate):
    try:
        # sign_up is synchronous in supabase-py v2 — no await needed
        auth_response = supabase.sign_up(
            user_data.email,
            user_data.password,
            {
                "name": user_data.name,
                "role": user_data.role.value,
                "skills": user_data.skills,
                "social_links": user_data.social_links,
            },
        )

        if auth_response and auth_response.user:
            return {
                "user": UserResponse(
                    id=auth_response.user.id,
                    email=auth_response.user.email,
                    name=user_data.name,
                    role=user_data.role,
                    skills=user_data.skills,
                    social_links=user_data.social_links,
                    created_at=auth_response.user.created_at,
                    updated_at=auth_response.user.updated_at,
                ),
                "session": (
                    {
                        "access_token": auth_response.session.access_token,
                        "refresh_token": auth_response.session.refresh_token,
                        "token_type": auth_response.session.token_type,
                        "expires_in": auth_response.session.expires_in,
                    }
                    if auth_response.session
                    else None
                ),
            }
        else:
            raise HTTPException(status_code=400, detail="Signup failed")
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))


@router.post("/login")
async def login(credentials: UserLogin):
    try:
        # Use the helper method instead of raw client access
        response = supabase.sign_in(credentials.email, credentials.password)

        if response.user:
            metadata = getattr(response.user, "user_metadata", {}) or {}
            return {
                "user": UserResponse(
                    id=response.user.id,
                    email=response.user.email,
                    name=metadata.get("name", ""),
                    role=metadata.get("role", "member"),
                    skills=metadata.get("skills", []),
                    social_links=metadata.get("social_links"),
                    created_at=response.user.created_at,
                    updated_at=response.user.updated_at,
                ),
                "session": (
                    {
                        "access_token": response.session.access_token,
                        "refresh_token": response.session.refresh_token,
                        "token_type": response.session.token_type,
                        "expires_in": response.session.expires_in,
                    }
                    if response.session
                    else None
                ),
            }
        else:
            raise HTTPException(status_code=400, detail="Login failed")
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))


@router.post("/logout")
async def logout():
    try:
        supabase.client.auth.sign_out()
        return {"message": "Logged out successfully"}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))