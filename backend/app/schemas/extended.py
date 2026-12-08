from pydantic import BaseModel
from typing import Optional, List
from datetime import datetime

# Event schemas
class EventBase(BaseModel):
    title: str
    description: Optional[str] = None
    date: datetime
    time: str
    location: str
    category: str
    max_attendees: int

class EventCreate(EventBase):
    pass

class EventResponse(EventBase):
    id: str
    club_id: str
    created_by: str
    attendees: int
    status: str
    created_at: datetime
    updated_at: datetime

# Finance schemas
class FinanceRecordBase(BaseModel):
    title: str
    description: Optional[str] = None
    amount: float
    type: str  # 'income' or 'expense'
    category: str

class FinanceRecordCreate(FinanceRecordBase):
    pass

class FinanceRecordResponse(FinanceRecordBase):
    id: str
    club_id: str
    created_by: str
    created_at: datetime
    updated_at: datetime

# Alumni schemas
class AlumniMentorBase(BaseModel):
    name: str
    email: str
    company: Optional[str] = None
    position: Optional[str] = None
    skills: List[str] = []
    bio: Optional[str] = None
    linkedin: Optional[str] = None
    graduation_year: Optional[int] = None

class AlumniMentorCreate(AlumniMentorBase):
    is_available: bool = True

class AlumniMentorResponse(AlumniMentorBase):
    id: str
    is_available: bool
    created_at: datetime

class AlumniConnectionRequestBase(BaseModel):
    mentor_id: str
    message: str

class AlumniConnectionRequestCreate(AlumniConnectionRequestBase):
    pass

class AlumniConnectionRequestResponse(AlumniConnectionRequestBase):
    id: str
    student_id: str
    status: str
    created_at: datetime
    updated_at: datetime

# AI schemas
class AIEventSuggestion(BaseModel):
    title: str
    description: str
    category: str
    estimated_attendance: int
    difficulty: str
    duration: Optional[str] = None
    resources_needed: Optional[List[str]] = None

class AIGrowthInsight(BaseModel):
    growth_score: int
    recommendations: List[dict]
    metrics: dict
    trends: dict

class EngagementAnalytics(BaseModel):
    overall_score: int
    member_engagement: dict
    event_engagement: dict
    task_engagement: dict
    recommendations: List[str]
    trends: dict
