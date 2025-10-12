from fastapi import WebSocket, WebSocketDisconnect
from typing import Dict, List
import json

class ConnectionManager:
    def __init__(self):
        self.active_connections: Dict[str, List[WebSocket]] = {}
    
    async def connect(self, websocket: WebSocket, club_id: str):
        await websocket.accept()
        if club_id not in self.active_connections:
            self.active_connections[club_id] = []
        self.active_connections[club_id].append(websocket)
    
    def disconnect(self, websocket: WebSocket, club_id: str):
        if club_id in self.active_connections:
            self.active_connections[club_id].remove(websocket)
    
    async def broadcast_to_club(self, message: dict, club_id: str):
        if club_id in self.active_connections:
            for connection in self.active_connections[club_id]:
                try:
                    await connection.send_json(message)
                except:
                    pass

manager = ConnectionManager()