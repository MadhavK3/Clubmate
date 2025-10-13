from fastapi import APIRouter, HTTPException, Depends
from app.database.supabase_client import supabase
from app.schemas.user import UserCreate, UserResponse, UserLogin

router = APIRouter()

@router.post("/signup")
async def signup(user_data: UserCreate):
    try:
        # Create user in Supabase Auth
        auth_response = await supabase.sign_up(
            user_data.email,
            user_data.password,
            {
                "name": user_data.name,
                "role": user_data.role,
                "skills": user_data.skills
            }
        )

        if auth_response.user:
            # Store additional user data in users table
            user_info = {
                "id": auth_response.user.id,
                "email": user_data.email,
                "name": user_data.name,
                "role": user_data.role.value,
                "skills": user_data.skills
            }

            # Insert into users table (you'll need to create this table in Supabase)
            supabase.client.table("users").insert(user_info).execute()

            return {
                "user": UserResponse(
                    id=auth_response.user.id,
                    email=auth_response.user.email,
                    name=user_data.name,
                    role=user_data.role,
                    skills=user_data.skills,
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
        return response
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

@router.post("/logout")
async def logout():
    try:
        await supabase.client.auth.sign_out()
        return {"message": "Logged out successfully"}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))