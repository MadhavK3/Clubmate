from fastapi import APIRouter, Depends, HTTPException
from app.auth.dependencies import get_current_user, require_roles
from app.database.supabase_client import supabase
from datetime import datetime
from typing import List, Dict, Any

router = APIRouter()

# Finance endpoints
@router.post("/{club_id}")
async def create_finance_record(
    club_id: str,
    finance_data: dict,
    current_user: dict = Depends(require_roles(["admin", "treasurer"]))
):
    try:
        finance_data["club_id"] = club_id
        finance_data["created_by"] = current_user.id
        
        response = supabase.client.table("finance_records").insert(finance_data).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}")
async def get_finance_records(
    club_id: str,
    current_user: dict = Depends(require_roles(["admin", "treasurer"]))
):
    try:
        response = supabase.client.table("finance_records").select("*").eq("club_id", club_id).order("created_at", desc=True).execute()
        return response.data
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/{club_id}/analytics")
async def get_finance_analytics(
    club_id: str,
    current_user: dict = Depends(require_roles(["admin", "treasurer"]))
):
    try:
        response = supabase.client.table("finance_records").select("*").eq("club_id", club_id).execute()
        records = response.data if response.data else []
        
        # Calculate analytics
        total_income = sum(record.get("amount", 0) for record in records if record.get("type") == "income")
        total_expenses = sum(record.get("amount", 0) for record in records if record.get("type") == "expense")
        balance = total_income - total_expenses
        
        # Monthly breakdown
        monthly_data = {}
        for record in records:
            month_key = record.get("created_at", "")[:7]  # YYYY-MM
            if month_key not in monthly_data:
                monthly_data[month_key] = {"income": 0, "expenses": 0}
            
            if record.get("type") == "income":
                monthly_data[month_key]["income"] += record.get("amount", 0)
            else:
                monthly_data[month_key]["expenses"] += record.get("amount", 0)
        
        # Category breakdown
        category_data = {}
        for record in records:
            category = record.get("category", "Other")
            if category not in category_data:
                category_data[category] = {"income": 0, "expenses": 0}
            
            if record.get("type") == "income":
                category_data[category]["income"] += record.get("amount", 0)
            else:
                category_data[category]["expenses"] += record.get("amount", 0)
        
        return {
            "total_income": total_income,
            "total_expenses": total_expenses,
            "balance": balance,
            "monthly_data": monthly_data,
            "category_data": category_data,
            "total_records": len(records)
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.put("/{club_id}/{record_id}")
async def update_finance_record(
    club_id: str,
    record_id: str,
    finance_data: dict,
    current_user: dict = Depends(require_roles(["admin", "treasurer"]))
):
    try:
        response = supabase.client.table("finance_records").update(finance_data).eq("id", record_id).eq("club_id", club_id).execute()
        return response.data[0]
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.delete("/{club_id}/{record_id}")
async def delete_finance_record(
    club_id: str,
    record_id: str,
    current_user: dict = Depends(require_roles(["admin", "treasurer"]))
):
    try:
        supabase.client.table("finance_records").delete().eq("id", record_id).eq("club_id", club_id).execute()
        return {"message": "Finance record deleted successfully"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
