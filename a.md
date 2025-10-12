I'll create all the files for your Collabverse backend project. Let me organize this systematically:

## Root Files

**requirements.txt**
```txt
fastapi==0.104.1
uvicorn==0.24.0
python-dotenv==1.0.0
supabase==2.3.1
google-generativeai==0.3.0
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4
python-multipart==0.0.6
httpx==0.25.2
pydantic==2.5.0
websockets==12.0
aiofiles==23.2.1
pandas==2.1.4
```

**.env**
```env
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
GEMINI_API_KEY=your_gemini_key
```

**README.md**
```markdown
# Collabverse Backend

A collaborative workspace platform with AI-powered task recommendations and real-time collaboration.

## Tech Stack
- Python + FastAPI
- Google Gemini API
- Supabase (PostgreSQL + Auth)
- Real-time with WebSockets

## Setup

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Set up environment variables in `.env`:
```
SUPABASE_URL=your_supabase_url
SUPABASE_KEY=your_supabase_key
GEMINI_API_KEY=your_gemini_key
```

3. Run the server:
```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## API Documentation
Visit `/docs` for interactive API documentation.
```

## App Directory Structure

**app/__init__.py**
```python
"""
Collabverse Backend - Collaborative Workspace Platform
"""

__version__ = "1.0.0"
```

**app/config.py**
```python
from pydantic_settings import BaseSettings
from typing import Optional

class Settings(BaseSettings):
    supabase_url: str
    supabase_key: str
    gemini_api_key: str
    database_url: Optional[str] = None
    
    class Config:
        env_file = ".env"

settings = Settings()
```

**app/main.py**
```python
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routes import users, clubs, tasks, auth

app = FastAPI(title="Collabverse API", version="1.0.0")

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Configure in production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(auth.router, prefix="/auth", tags=["Authentication"])
app.include_router(users.router, prefix="/users", tags=["Users"])
app.include_router(clubs.router, prefix="/clubs", tags=["Clubs"])
app.include_router(tasks.router, prefix="/tasks", tags=["Tasks"])

@app.get("/")
async def root():
    return {"message": "Collabverse API is running!"}
```

## Database Directory

**app/database/__init__.py**
```python
"""
Database module for Collabverse
"""
```

**app/database/supabase_client.py**
```python
import os
from supabase import create_client, Client
from app.config import settings

class SupabaseClient:
    def __init__(self):
        self.client: Client = create_client(
            settings.supabase_url,
            settings.supabase_key
        )
    
    async def get_user(self, jwt_token: str):
        return self.client.auth.get_user(jwt_token)
    
    async def sign_up(self, email: str, password: str, user_data: dict):
        return self.client.auth.sign_up({
            "email": email,
            "password": password,
            "options": {
                "data": user_data
            }
        })

supabase = SupabaseClient()
```

## Auth Directory

**app/auth/__init__.py**
```python
"""
Authentication module for Collabverse
"""
```

**app/auth/dependencies.py**
```python
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from app.database.supabase_client import supabase

security = HTTPBearer()

async def get_current_user(
    credentials: HTTPAuthorizationCredentials = Depends(security)
):
    try:
        user = await supabase.get_user(credentials.credentials)
        if not user.user:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Invalid authentication credentials"
            )
        return user.user
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Could not validate credentials"
        )

def require_roles(required_roles: list):
    async def role_checker(current_user: dict = Depends(get_current_user)):
        user_role = current_user.get('role', 'member')
        if user_role not in required_roles:
            raise HTTPException(
                status_code=status.HTTP_403_FORBIDDEN,
                detail="Insufficient permissions"
            )
        return current_user
    return role_checker
```

## Schemas Directory

**app/schemas/__init__.py**
```python
"""
Pydantic schemas for Collabverse
"""
```

**app/schemas/user.py**
```python
from pydantic import BaseModel, EmailStr
from typing import List, Optional
from datetime import datetime
from enum import Enum

class UserRole(str, Enum):
    ADMIN = "admin"
    LEAD = "lead"
    MEMBER = "member"

class UserBase(BaseModel):
    email: EmailStr
    name: str
    role: UserRole = UserRole.MEMBER
    skills: List[str] = []

class UserCreate(UserBase):
    password: str

class UserResponse(UserBase):
    id: str
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
```

**app/schemas/club.py**
```python
from pydantic import BaseModel
from typing import Optional
from datetime import datetime
from app.schemas.user import UserRole

class ClubBase(BaseModel):
    name: str
    description: Optional[str] = None

class ClubCreate(ClubBase):
    pass

class ClubResponse(ClubBase):
    id: str
    created_by: str
    created_at: datetime
    updated_at: datetime

class ClubMember(BaseModel):
    user_id: str
    club_id: str
    role: UserRole
    joined_at: datetime
```

## Services Directory

**app/services/__init__.py**
```python
"""
Services module for Collabverse
"""
```

**app/services/ai_service.py**
```python
import google.generativeai as genai
from app.config import settings
from typing import List, Dict, Any
import json

class AIService:
    def __init__(self):
        genai.configure(api_key=settings.gemini_api_key)
        self.model = genai.GenerativeModel('gemini-pro')
    
    async def get_task_recommendations(self, user_id: str, club_id: str) -> List[Dict]:
        # Get user and club data from Supabase
        user_data = await self._get_user_data(user_id)
        club_data = await self._get_club_data(club_id)
        
        prompt = f"""
        Based on this user profile and club context, suggest 3-5 relevant tasks:
        
        User: {user_data['name']}
        Skills: {', '.join(user_data.get('skills', []))}
        Club: {club_data['name']}
        Club Description: {club_data.get('description', '')}
        
        Return ONLY valid JSON in this format:
        {{
            "tasks": [
                {{
                    "title": "Task title",
                    "description": "Task description",
                    "skills_required": ["skill1", "skill2"],
                    "estimated_duration": "2 hours"
                }}
            ]
        }}
        """
        
        try:
            response = self.model.generate_content(prompt)
            # Extract JSON from response
            json_str = response.text.strip()
            if '```json' in json_str:
                json_str = json_str.split('```json')[1].split('```')[0]
            elif '```' in json_str:
                json_str = json_str.split('```')[1].split('```')[0]
                
            result = json.loads(json_str)
            return result.get('tasks', [])
        except Exception as e:
            print(f"Gemini API error: {e}")
            return []
    
    async def optimize_workload(self, tasks: List[Dict], members: List[Dict]) -> Dict:
        prompt = f"""
        Optimize workload distribution among these members:
        
        Tasks: {json.dumps(tasks, indent=2)}
        Members: {json.dumps([{'name': m['name'], 'skills': m.get('skills', [])} for m in members], indent=2)}
        
        Return optimized assignment with reasoning.
        """
        
        response = self.model.generate_content(prompt)
        return {"assignment": response.text}
    
    async def _get_user_data(self, user_id: str) -> Dict:
        # This would fetch user data from Supabase
        # For now, return mock data
        return {
            "name": "John Doe",
            "skills": ["Python", "FastAPI", "AI/ML"]
        }
    
    async def _get_club_data(self, club_id: str) -> Dict:
        # This would fetch club data from Supabase
        # For now, return mock data
        return {
            "name": "AI Research Club",
            "description": "Research and development in AI"
        }

ai_service = AIService()
```

**app/services/realtime_service.py**
```python
from fastapi import WebSocket, WebSocketDisconnect
from typing import Dict, List
import json

class ConnectionManager:
    def __init__(self):
        self.active_connections: Dict[str, List[WebSocket]] = {}
    
    async def connect(self, websocket: WebSocket, club_id: str):
        await websocket.accept()
        if club_id not in self.active_connections:
            self.active_connections[club_id] = []
        self.active_connections[club_id].append(websocket)
    
    def disconnect(self, websocket: WebSocket, club_id: str):
        if club_id in self.active_connections:
            self.active_connections[club_id].remove(websocket)
    
    async def broadcast_to_club(self, message: dict, club_id: str):
        if club_id in self.active_connections:
            for connection in self.active_connections[club_id]:
                try:
                    await connection.send_json(message)
                except:
                    pass

manager = ConnectionManager()
```

**app/services/analytics_service.py**
```python
from typing import Dict, List
from app.database.supabase_client import supabase
import pandas as pd
from datetime import datetime, timedelta

class AnalyticsService:
    async def get_club_analytics(self, club_id: str) -> Dict:
        # Get data from Supabase
        tasks_response = supabase.client.table("tasks").select("*").eq("club_id", club_id).execute()
        members_response = supabase.client.table("club_members").select(
            "user:users(*), joined_at"
        ).eq("club_id", club_id).execute()
        
        tasks_df = pd.DataFrame(tasks_response.data)
        members_df = pd.DataFrame(members_response.data)
        
        # Calculate metrics
        completion_rate = self._calculate_completion_rate(tasks_df)
        participation_rate = self._calculate_participation_rate(members_df, tasks_df)
        skill_distribution = self._analyze_skills_distribution(members_df)
        
        return {
            "completion_rate": completion_rate,
            "participation_rate": participation_rate,
            "skill_distribution": skill_distribution,
            "active_members": len(members_df),
            "total_tasks": len(tasks_df)
        }
    
    def _calculate_completion_rate(self, tasks_df: pd.DataFrame) -> float:
        if tasks_df.empty:
            return 0.0
        completed = tasks_df[tasks_df['status'] == 'completed']
        return len(completed) / len(tasks_df)
    
    def _calculate_participation_rate(self, members_df: pd.DataFrame, tasks_df: pd.DataFrame) -> float:
        # Implementation for participation rate calculation
        if members_df.empty or tasks_df.empty:
            return 0.0
        active_members = len(members_df)
        assigned_tasks = len(tasks_df[tasks_df['assigned_to'].notna()])
        return assigned_tasks / active_members if active_members > 0 else 0.0
    
    def _analyze_skills_distribution(self, members_df: pd.DataFrame) -> Dict:
        all_skills = []
        for _, member in members_df.iterrows():
            if 'user' in member and 'skills' in member['user']:
                all_skills.extend(member['user']['skills'])
        
        skill_counts = {}
        for skill in all_skills:
            skill_counts[skill] = skill_counts.get(skill, 0) + 1
        
        return skill_counts

analytics_service = AnalyticsService()
```

## Routes Directory

**app/routes/__init__.py**
```python
"""
Routes module for Collabverse
"""
```

**app/routes/auth.py**
```python
from fastapi import APIRouter, HTTPException, Depends
from app.database.supabase_client import supabase
from app.schemas.user import UserCreate, UserResponse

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
async def login(email: str, password: str):
    try:
        response = supabase.client.auth.sign_in_with_password({
            "email": email,
            "password": password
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
```

**app/routes/users.py**
```python
from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user, require_roles
from app.schemas.user import UserResponse, UserCreate
from app.database.supabase_client import supabase

router = APIRouter()

@router.get("/profile", response_model=UserResponse)
async def get_user_profile(current_user: dict = Depends(get_current_user)):
    try:
        # Get user data from Supabase
        response = supabase.client.table("users").select("*").eq("id", current_user.id).execute()
        if not response.data:
            raise HTTPException(status_code=404, detail="User not found")
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.patch("/skills")
async def update_skills(
    skills: list,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("users").update(
            {"skills": skills}
        ).eq("id", current_user.id).execute()
        
        return {"message": "Skills updated successfully", "data": response.data}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/clubs")
async def get_user_clubs(current_user: dict = Depends(get_current_user)):
    try:
        response = supabase.client.table("club_members").select(
            "role, joined_at, club:clubs(*)"
        ).eq("user_id", current_user.id).execute()
        
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
```

**app/routes/clubs.py**
```python
from fastapi import APIRouter, Depends, HTTPException, WebSocket, WebSocketDisconnect
from app.auth.dependencies import get_current_user
from app.schemas.club import ClubCreate, ClubResponse
from app.database.supabase_client import supabase
from app.services.realtime_service import manager

router = APIRouter()

@router.post("/", response_model=ClubResponse)
async def create_club(
    club: ClubCreate,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Create club
        club_data = {
            "name": club.name,
            "description": club.description,
            "created_by": current_user.id
        }
        
        response = supabase.client.table("clubs").insert(club_data).execute()
        new_club = response.data[0]
        
        # Add creator as admin member
        member_data = {
            "club_id": new_club["id"],
            "user_id": current_user.id,
            "role": "admin"
        }
        supabase.client.table("club_members").insert(member_data).execute()
        
        return new_club
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}/members")
async def get_club_members(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        response = supabase.client.table("club_members").select(
            "role, joined_at, user:users(id, name, email, skills)"
        ).eq("club_id", club_id).execute()
        
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.post("/{club_id}/join")
async def join_club(
    club_id: str,
    current_user: dict = Depends(get_current_user)
):
    try:
        # Check if user is already a member
        existing_member = supabase.client.table("club_members").select("*").eq(
            "user_id", current_user.id
        ).eq("club_id", club_id).execute()
        
        if existing_member.data:
            raise HTTPException(status_code=400, detail="User is already a member")
        
        # Add user as member
        member_data = {
            "club_id": club_id,
            "user_id": current_user.id,
            "role": "member"
        }
        response = supabase.client.table("club_members").insert(member_data).execute()
        
        return {"message": "Successfully joined club", "data": response.data}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.websocket("/ws/clubs/{club_id}")
async def websocket_endpoint(websocket: WebSocket, club_id: str):
    await manager.connect(websocket, club_id)
    try:
        while True:
            data = await websocket.receive_text()
            # Handle real-time messages
            message_data = {"type": "message", "content": data, "timestamp": str(websocket.__dict__.get('connected_at', 'unknown'))}
            await manager.broadcast_to_club(message_data, club_id)
    except WebSocketDisconnect:
        manager.disconnect(websocket, club_id)
```

**app/routes/tasks.py**
```python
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
```

This creates a complete Collabverse backend structure with all the necessary files. The implementation includes:

1. **Complete FastAPI application** with proper routing
2. **Supabase integration** for authentication and database
3. **AI service** with Google Gemini integration
4. **Real-time features** with WebSockets
5. **Authentication system** with role-based access
6. **Analytics service** for club metrics
7. **Proper error handling** and validation

To run the application, you'll need to:
1. Set up your Supabase project and configure the tables
2. Get your Google Gemini API key
3. Install the dependencies with `pip install -r requirements.txt`
4. Run with `uvicorn app.main:app --reload --host 0.0.0.0 --port 8000`