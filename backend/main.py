import os

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from openai import AsyncOpenAI

app = FastAPI(
    title="MOON AI",
    description="Your World of Intelligence",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["GET", "POST"],
    allow_headers=["*"],
)

client = AsyncOpenAI(
    api_key=os.getenv("OPENAI_API_KEY")
)


class ChatRequest(BaseModel):
    message: str = Field(min_length=1, max_length=10000)


class ChatResponse(BaseModel):
    reply: str
    app: str = "MOON AI"


@app.get("/")
async def home():
    return {
        "name": "MOON AI",
        "message": "Welcome to MOON AI Backend!",
        "status": "running"
    }


@app.get("/health")
async def health():
    return {"status": "healthy"}


@app.post("/chat", response_model=ChatResponse)
async def chat(request: ChatRequest):

    if not os.getenv("OPENAI_API_KEY"):
        raise HTTPException(
            status_code=503,
            detail="AI service is not configured yet."
        )

    try:
        response = await client.responses.create(
            model=os.getenv("OPENAI_MODEL", "gpt-5.5"),
            instructions=(
                "You are MOON AI, a helpful, friendly and "
                "intelligent AI assistant. "
                "Answer clearly and accurately."
            ),
            input=request.message
        )

        return ChatResponse(
            reply=response.output_text
        )

    except Exception:
        raise HTTPException(
            status_code=502,
            detail="AI service temporarily unavailable."
)
