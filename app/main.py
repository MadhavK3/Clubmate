from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routes import users, clubs, tasks, auth, events, finance, alumni, ai, resume
import os

app = FastAPI(title="Hacktopia API", version="1.0.0")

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
app.include_router(events.router, prefix="/events", tags=["Events"])
app.include_router(finance.router, prefix="/finance", tags=["Finance"])
app.include_router(alumni.router, prefix="/alumni", tags=["Alumni"])
app.include_router(ai.router, prefix="/ai", tags=["AI"])
app.include_router(resume.router, prefix="/resume", tags=["Resume"])


@app.get("/")
async def root():
    return {"message": "Hacktopia API is running!"}

@app.get("/health")
async def health_check():
    return {"status": "healthy", "message": "Hacktopia API is running!"}