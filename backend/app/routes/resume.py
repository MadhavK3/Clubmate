import os
import uuid
from fastapi import APIRouter, Depends, HTTPException
from fastapi.responses import FileResponse
from app.auth.dependencies import get_current_user
from app.database.supabase_client import supabase

router = APIRouter()

# Safe directory for generated resumes
RESUME_DIR = os.path.join(os.path.dirname(__file__), "..", "..", "generated_resumes")
os.makedirs(RESUME_DIR, exist_ok=True)


async def generate_mock_resume(user_data: dict) -> str:
    """Generate a mock resume PDF and return a safe file ID (not a path)."""
    file_id = str(uuid.uuid4())
    file_path = os.path.join(RESUME_DIR, f"{file_id}.pdf")
    with open(file_path, "w", encoding="utf-8") as f:
        f.write(f"Mock Resume for {user_data.get('name', 'Unknown')}")
    return file_id


@router.post("/generate")
async def generate_resume(current_user=Depends(get_current_user)):
    """Generates a resume for the current user."""
    try:
        user_response = supabase.client.table("users").select("*").eq("id", current_user.id).execute()
        if not user_response.data:
            raise HTTPException(status_code=404, detail="User not found")
        user_data = user_response.data[0]

        file_id = await generate_mock_resume(user_data)

        return {"message": "Resume generated successfully", "file_id": file_id}

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Failed to generate resume: {e}")


@router.get("/download/{file_id}")
async def download_resume(
    file_id: str,
    current_user=Depends(get_current_user),
):
    """Downloads a generated resume by its safe UUID file ID."""
    # Validate file_id is a proper UUID to prevent path traversal
    try:
        uuid.UUID(file_id, version=4)
    except ValueError:
        raise HTTPException(status_code=400, detail="Invalid file ID")

    file_path = os.path.join(RESUME_DIR, f"{file_id}.pdf")

    # Ensure resolved path is within RESUME_DIR (defense in depth)
    resolved = os.path.realpath(file_path)
    if not resolved.startswith(os.path.realpath(RESUME_DIR)):
        raise HTTPException(status_code=403, detail="Access denied")

    if not os.path.exists(resolved):
        raise HTTPException(status_code=404, detail="Resume not found")

    return FileResponse(path=resolved, filename="resume.pdf", media_type="application/pdf")