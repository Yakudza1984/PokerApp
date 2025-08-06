from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class Move(BaseModel):
    action: str

@app.post("/move")
async def handle_move(move: Move):
    print(f"Ход получен: {move.action}")
    return {"status": "ok", "received": move.action}