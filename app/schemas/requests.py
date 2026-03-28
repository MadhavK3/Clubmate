"""Request body schemas for API endpoints."""

from pydantic import BaseModel
from typing import Optional, List, Dict
from datetime import datetime


# ---------- Tasks ----------
class TaskCreate(BaseModel):
    title: str
    description: Optional[str] = None
    priority: str = "medium"
    assigned_to: Optional[str] = None
    due_date: Optional[datetime] = None


class TaskUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None
    status: Optional[str] = None
    priority: Optional[str] = None
    assigned_to: Optional[str] = None
    due_date: Optional[datetime] = None


# ---------- Events ----------
class EventCreate(BaseModel):
    title: str
    description: Optional[str] = None
    date: datetime
    time: str
    location: str
    category: str
    max_attendees: int = 50


class EventUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None
    date: Optional[datetime] = None
    time: Optional[str] = None
    location: Optional[str] = None
    category: Optional[str] = None
    max_attendees: Optional[int] = None
    status: Optional[str] = None


# ---------- Finance ----------
class FinanceRecordCreate(BaseModel):
    title: str
    description: Optional[str] = None
    amount: float
    type: str  # 'income' or 'expense'
    category: str


class FinanceRecordUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None
    amount: Optional[float] = None
    type: Optional[str] = None
    category: Optional[str] = None


# ---------- Alumni ----------
class AlumniConnectionCreate(BaseModel):
    mentor_id: str
    message: str


# ---------- Users ----------
class SkillsUpdate(BaseModel):
    skills: List[str]


class SocialLinksUpdate(BaseModel):
    social_links: Dict[str, str]


# ---------- AI ----------
class ChatMessage(BaseModel):
    message: str
