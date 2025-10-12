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