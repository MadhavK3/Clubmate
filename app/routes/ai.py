from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user
from app.services.ai_service import ai_service
from app.database.supabase_client import supabase
from app.schemas.requests import ChatMessage

router = APIRouter()


@router.get("/event-suggestions/{club_id}")
async def get_ai_event_suggestions(
    club_id: str,
    current_user=Depends(get_current_user),
):
    """Get AI-generated event suggestions for a club."""
    try:
        club_response = (
            supabase.client.table("clubs").select("*").eq("id", club_id).execute()
        )
        if not club_response.data:
            raise HTTPException(status_code=404, detail="Club not found")

        club_data = club_response.data[0]

        events_response = (
            supabase.client.table("events")
            .select("title")
            .eq("club_id", club_id)
            .order("created_at", desc=True)
            .limit(5)
            .execute()
        )
        recent_events = events_response.data if events_response.data else []

        # Real Gemini-powered suggestions
        suggestions = await ai_service.get_event_suggestions(club_data, recent_events)

        return {
            "club_name": club_data.get("name", "Unknown Club"),
            "suggestions": suggestions,
            "insights": {
                "recommended_frequency": "Weekly",
                "best_time": "Evening (6-8 PM)",
                "popular_categories": ["Workshop", "Competition", "Networking"],
            },
        }
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/growth-insights/{club_id}")
async def get_ai_growth_insights(
    club_id: str,
    current_user=Depends(get_current_user),
):
    """Get AI-computed growth insights for a club."""
    try:
        tasks_response = (
            supabase.client.table("tasks")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        tasks = tasks_response.data if tasks_response.data else []

        members_response = (
            supabase.client.table("club_members")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        members = members_response.data if members_response.data else []

        events_response = (
            supabase.client.table("events")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        events = events_response.data if events_response.data else []

        # Compute real metrics
        completed_tasks = len(
            [t for t in tasks if t.get("status") == "completed"]
        )
        completion_rate = completed_tasks / len(tasks) if tasks else 0

        active_roles = {"admin", "member", "lead"}
        active_count = len(
            [m for m in members if m.get("role", "").lower() in active_roles]
        )
        participation_rate = active_count / len(members) if members else 0

        growth_score = min(100, int((completion_rate + participation_rate) * 50))

        return {
            "growth_score": growth_score,
            "recommendations": [
                {
                    "title": "Increase Member Engagement",
                    "description": "Consider adding more interactive activities to boost engagement.",
                    "priority": "High",
                    "impact": "Medium",
                },
                {
                    "title": "Optimize Task Management",
                    "description": "Improve task completion rates through better planning.",
                    "priority": "Medium",
                    "impact": "High",
                },
                {
                    "title": "Expand Event Portfolio",
                    "description": "Diversify event types to attract different member segments.",
                    "priority": "Low",
                    "impact": "Medium",
                },
            ],
            "metrics": {
                "completion_rate": round(completion_rate, 3),
                "participation_rate": round(participation_rate, 3),
                "total_members": len(members),
                "total_events": len(events),
                "total_tasks": len(tasks),
                "completed_tasks": completed_tasks,
            },
            "trends": {
                "task_completion": f"{int(completion_rate * 100)}%",
            },
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/chat/{club_id}")
async def clubmate_chat(
    club_id: str,
    chat_data: ChatMessage,
    current_user=Depends(get_current_user),
):
    """ClubMate AI Chat Assistant powered by Gemini."""
    from app.main import logger
    logger.info(f"AI Chat request for club {club_id} from user {current_user.id}")
    try:
        ai_response = await ai_service.get_chat_response(
            user_id=current_user.id,
            club_id=club_id,
            user_query=chat_data.message,
        )
        return {"response": ai_response}
    except Exception as e:
        logger.error(f"Error processing AI chat request: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"AI Assistant error: {str(e)}",
        )


@router.get("/engagement-insights/{club_id}")
async def get_engagement_analytics(
    club_id: str,
    current_user=Depends(get_current_user),
):
    """Get real engagement analytics for a club."""
    try:
        members_response = (
            supabase.client.table("club_members")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        members = members_response.data if members_response.data else []

        events_response = (
            supabase.client.table("events")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        events = events_response.data if events_response.data else []

        tasks_response = (
            supabase.client.table("tasks")
            .select("*")
            .eq("club_id", club_id)
            .execute()
        )
        tasks = tasks_response.data if tasks_response.data else []

        # Compute real metrics
        active_roles = {"admin", "member", "lead"}
        active_members = len(
            [m for m in members if m.get("role", "").lower() in active_roles]
        )
        total_events = len(events)
        completed_tasks = len(
            [t for t in tasks if t.get("status") == "completed"]
        )
        total_tasks = len(tasks)
        completion_rate = (
            int((completed_tasks / total_tasks) * 100) if total_tasks else 0
        )

        # Engagement score based on real data
        member_score = min(100, active_members * 10) if active_members else 0
        event_score = min(100, total_events * 15) if total_events else 0
        task_score = completion_rate
        overall_score = int((member_score + event_score + task_score) / 3)

        return {
            "overall_score": overall_score,
            "member_engagement": {
                "active_members": active_members,
                "total_members": len(members),
                "engagement_rate": (
                    int((active_members / len(members)) * 100) if members else 0
                ),
            },
            "event_engagement": {
                "total_events": total_events,
                "upcoming_events": len(
                    [e for e in events if e.get("status") == "upcoming"]
                ),
            },
            "task_engagement": {
                "total_tasks": total_tasks,
                "completed_tasks": completed_tasks,
                "completion_rate": completion_rate,
            },
            "recommendations": [
                "Organize more interactive workshops to boost participation",
                "Implement a mentorship program to improve retention",
                "Create skill-based task assignments to increase completion",
            ],
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))