from fastapi import APIRouter, HTTPException, Depends
from app.database.supabase_client import supabase
from app.schemas.user import UserCreate, UserResponse, UserLogin

router = APIRouter()

@router.post("/signup")
async def signup(user_data: UserCreate):
    try:
        # Create user in Supabase Auth
        auth_response = supabase.sign_up(
            user_data.email, 
            user_data.password,
            {
                "name": user_data.name,
                "role": user_data.role.value,
                "skills": user_data.skills,
                "social_links": user_data.social_links, # <<-- ADDED
            }
        )
        
        if auth_response and auth_response.user:
            return {
                "user": UserResponse(
                    id=auth_response.user.id,
                    email=auth_response.user.email,
                    name=user_data.name,
                    role=user_data.role,
                    skills=user_data.skills,
                    social_links=user_data.social_links, # <<-- ADDED
                    created_at=auth_response.user.created_at,
                    updated_at=auth_response.user.updated_at
                ),
                "session": auth_response.session
            }
        else:
            raise HTTPException(status_code=400, detail="Signup failed")
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

@router.post("/login")
async def login(credentials: UserLogin):
    try:
        response = supabase.client.auth.sign_in_with_password({
            "email": credentials.email,
            "password": credentials.password
        })
        if response.user:
            return {
                "user": UserResponse(
                    id=response.user.id,
                    email=response.user.email,
                    name=response.user.user_metadata.get('name', ''),
                    role=response.user.user_metadata.get('role', 'member'),
                    skills=response.user.user_metadata.get('skills', []),
                    social_links=response.user.user_metadata.get('social_links', None), # <<-- ADDED
                    created_at=response.user.created_at,
                    updated_at=response.user.updated_at
                ),
                "session": response.session
            }
        else:
            raise HTTPException(status_code=400, detail="Login failed")
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

@router.post("/logout")
async def logout():
    try:
        supabase.client.auth.sign_out()
        return {"message": "Logged out successfully"}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))