from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from app.database.supabase_client import supabase

security = HTTPBearer()


async def get_current_user(
    credentials: HTTPAuthorizationCredentials = Depends(security),
):
    """Verify the Bearer token via Supabase and return the User object."""
    try:
        user_response = supabase.get_user(credentials.credentials)
        if not user_response.user:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Invalid authentication credentials",
            )
        return user_response.user
    except HTTPException:
        raise
    except Exception:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Could not validate credentials",
        )


def require_roles(required_roles: list):
    """Dependency factory that enforces role-based access.

    The Supabase User object stores custom claims in `user_metadata`,
    so we read the role from there — NOT from a top-level `.get()`.
    """

    async def role_checker(current_user=Depends(get_current_user)):
        # user_metadata is a dict set during sign-up
        metadata = getattr(current_user, "user_metadata", {}) or {}
        user_role = metadata.get("role", "member")

        if user_role not in required_roles:
            raise HTTPException(
                status_code=status.HTTP_403_FORBIDDEN,
                detail="Insufficient permissions",
            )
        return current_user

    return role_checker