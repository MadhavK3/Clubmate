from fastapi import WebSocket
from typing import Dict, List, Optional
import json
import logging

logger = logging.getLogger("hacktopia.realtime")


class ConnectionManager:
    """Manages WebSocket connections per club with user identity tracking."""

    def __init__(self):
        # club_id -> list of (websocket, user_id) tuples
        self.active_connections: Dict[str, List[tuple]] = {}

    async def connect(
        self, websocket: WebSocket, club_id: str, user_id: Optional[str] = None
    ):
        await websocket.accept()
        if club_id not in self.active_connections:
            self.active_connections[club_id] = []
        self.active_connections[club_id].append((websocket, user_id))
        logger.info(
            f"WebSocket connected: club={club_id}, user={user_id}, "
            f"total={len(self.active_connections[club_id])}"
        )

    def disconnect(self, websocket: WebSocket, club_id: str):
        if club_id in self.active_connections:
            self.active_connections[club_id] = [
                (ws, uid)
                for ws, uid in self.active_connections[club_id]
                if ws != websocket
            ]
            # Clean up empty lists
            if not self.active_connections[club_id]:
                del self.active_connections[club_id]
        logger.info(f"WebSocket disconnected: club={club_id}")

    async def broadcast_to_club(self, message: dict, club_id: str):
        if club_id not in self.active_connections:
            return

        dead_connections = []
        for ws, uid in self.active_connections[club_id]:
            try:
                await ws.send_json(message)
            except Exception as e:
                logger.warning(f"Failed to send to {uid}: {e}")
                dead_connections.append((ws, uid))

        # Clean up dead connections
        for dead in dead_connections:
            self.active_connections[club_id].remove(dead)

    def get_connected_count(self, club_id: str) -> int:
        return len(self.active_connections.get(club_id, []))


manager = ConnectionManager()