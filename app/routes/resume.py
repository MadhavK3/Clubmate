from fastapi import APIRouter, Depends, HTTPException
from fastapi.responses import FileResponse
from app.auth.dependencies import get_current_user
from app.database.supabase_client import supabase
import os

router = APIRouter()

# --- MOCK RESUME GENERATION ---
# In a real application, you would use a library like PyLaTeX to generate a real PDF.
async def generate_mock_resume(user_data: dict) -> str:
    # Create a dummy PDF file for demonstration
    file_path = f"/tmp/{user_data['id']}_resume.pdf"
    if not os.path.exists(file_path):
        with open(file_path, "w") as f:
            f.write(f"Mock Resume for {user_data['name']}")
    return file_path

@router.post("/generate")
async def generate_resume(current_user: dict = Depends(get_current_user)):
    """
    Generates a LaTeX-based PDF resume for the current user.
    """
    try:
        # 1. Fetch user data from Supabase
        user_response = supabase.client.table("users").select("*").eq("id", current_user.id).execute()
        if not user_response.data:
            raise HTTPException(status_code=404, detail="User not found")
        user_data = user_response.data[0]
        
        # 2. Generate the resume (using mock function)
        resume_path = await generate_mock_resume(user_data)
        
        # 3. Return the path to the generated resume
        return {"message": "Resume generated successfully", "file_path": resume_path}
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Failed to generate resume: {e}")

@router.get("/download/{file_path:path}")
async def download_resume(file_path: str):
    """
    Downloads the generated resume.
    """
    if not os.path.exists(file_path):
        raise HTTPException(status_code=404, detail="Resume not found")
    
    return FileResponse(path=file_path, filename="resume.pdf", media_type='application/pdf')