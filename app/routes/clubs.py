from fastapi import APIRouter, Depends, HTTPException, WebSocket, WebSocketDisconnect, Query
from app.auth.dependencies import get_current_user
from app.schemas.club import ClubCreate, ClubResponse
from app.database.supabase_client import supabase
from app.services.realtime_service import manager
from datetime import datetime
import logging

logger = logging.getLogger("hacktopia.clubs")

router = APIRouter()


@router.post("/", response_model=ClubResponse)
async def create_club(
    club: ClubCreate,
    current_user=Depends(get_current_user),
):
    try:
        club_data = {
            "name": club.name,
            "description": club.description,
            "created_by": current_user.id,
        }

        response = supabase.client.table("clubs").insert(club_data).execute()
        new_club = response.data[0]

        # Add creator as admin member
        member_data = {
            "club_id": new_club["id"],
            "user_id": current_user.id,
            "role": "admin",
        }
        supabase.client.table("club_members").insert(member_data).execute()

        return new_club
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/{club_id}/members")
async def get_club_members(
    club_id: str,
    current_user=Depends(get_current_user),
):
    try:
        response = (
            supabase.client.table("club_members")
            .select("role, joined_at, user:users(id, name, email, skills)")
            .eq("club_id", club_id)
            .execute()
        )
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/{club_id}/join")
async def join_club(
    club_id: str,
    current_user=Depends(get_current_user),
):
    try:
        # Check if user is already a member
        existing_member = (
            supabase.client.table("club_members")
            .select("*")
            .eq("user_id", current_user.id)
            .eq("club_id", club_id)
            .execute()
        )

        if existing_member.data:
            raise HTTPException(status_code=400, detail="User is already a member")

        member_data = {
            "club_id": club_id,
            "user_id": current_user.id,
            "role": "member",
        }
        response = (
            supabase.client.table("club_members").insert(member_data).execute()
        )

        return {"message": "Successfully joined club", "data": response.data}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# WebSocket endpoint — Fixed path (was /ws/clubs/{club_id}, should be /ws/{club_id})
# Since this router is mounted at /clubs, the full path becomes /clubs/ws/{club_id}
@router.websocket("/ws/{club_id}")
async def websocket_endpoint(
    websocket: WebSocket,
    club_id: str,
    token: str = Query(default=None),
):
    """WebSocket for real-time club communication.

    Connect via: ws://host/clubs/ws/{club_id}?token=<jwt_token>
    Token is optional for now but should be enforced in production.
    """
    user_id = None

    # Optional token-based auth for WebSocket
    if token:
        try:
            user_response = supabase.get_user(token)
            if user_response.user:
                user_id = user_response.user.id
        except Exception as e:
            logger.warning(f"WebSocket auth failed: {e}")

    await manager.connect(websocket, club_id, user_id)
    try:
        while True:
            data = await websocket.receive_text()
            message_data = {
                "type": "message",
                "content": data,
                "user_id": user_id,
                "timestamp": datetime.now().isoformat(),
            }
            await manager.broadcast_to_club(message_data, club_id)
    except WebSocketDisconnect:
        manager.disconnect(websocket, club_id)