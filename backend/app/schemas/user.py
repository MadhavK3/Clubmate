from pydantic import BaseModel, EmailStr
from typing import List, Optional, Dict
from datetime import datetime
from enum import Enum

class UserRole(str, Enum):
    ADMIN = "admin"
    LEAD = "lead"
    MEMBER = "member"
    TREASURER = "treasurer"
    PRESIDENT = "president"
    FACULTY = "faculty"
    ALUMNI = "alumni"

class UserBase(BaseModel):
    email: EmailStr
    name: str
    role: UserRole = UserRole.MEMBER
    skills: List[str] = []
    social_links: Optional[Dict[str, str]] = None # <<-- ADDED

class UserCreate(UserBase):
    password: str

class UserLogin(BaseModel):
    email: EmailStr
    password: str

class UserResponse(UserBase):
    id: str
    created_at: Optional[datetime] = None
    updated_at: Optional[datetime] = None

    class Config:
        from_attributes = True