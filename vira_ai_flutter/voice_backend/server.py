"""VIRA local neural TTS service. Run only on localhost."""
from __future__ import annotations

import io
import os
from pathlib import Path
from threading import Lock
from urllib.request import urlretrieve

import soundfile as sf
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import Response
from pydantic import BaseModel, Field

MODEL_DIR = Path(__file__).resolve().parent / "models"
MODEL_URL = "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.1/kokoro-v1.0.onnx"
VOICES_URL = "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.1/voices-v1.0.bin"
_model = None
_lock = Lock()

app = FastAPI(title="VIRA Natural Voice", version="1.0")
app.add_middleware(
    CORSMiddleware,
    allow_origin_regex=r"^http://localhost(:[0-9]+)?$",
    allow_methods=["GET", "POST"],
    allow_headers=["Content-Type"],
)

class SpeechRequest(BaseModel):
    text: str = Field(min_length=1, max_length=2000)
    voice: str = "am_fenrir"
    speed: float = Field(default=0.92, ge=0.7, le=1.3)

def load_model():
    global _model
    if _model is not None:
        return _model
    from kokoro_onnx import Kokoro
    MODEL_DIR.mkdir(parents=True, exist_ok=True)
    for name, url in [
        ("kokoro-v1.0.onnx", MODEL_URL),
        ("voices-v1.0.bin", VOICES_URL),
    ]:
        dest = MODEL_DIR / name
        if not dest.exists():
            print(f"Downloading {name} (first launch only)...", flush=True)
            tmp = dest.with_suffix(dest.suffix + ".part")
            try:
                urlretrieve(url, tmp)
                os.replace(tmp, dest)
            finally:
                tmp.unlink(missing_ok=True)
    _model = Kokoro(str(MODEL_DIR / "kokoro-v1.0.onnx"),
                    str(MODEL_DIR / "voices-v1.0.bin"))
    return _model

@app.get("/health")
def health():
    return {"status": "online", "engine": "kokoro-onnx",
            "voice": "am_fenrir", "loaded": _model is not None}

@app.post("/tts")
def tts(req: SpeechRequest):
    if req.voice not in {"am_fenrir", "am_michael", "bm_george", "bm_daniel"}:
        raise HTTPException(status_code=400, detail="Unsupported male voice")
    try:
        with _lock:
            engine = load_model()
            samples, sample_rate = engine.create(req.text, voice=req.voice,
                                                 speed=req.speed, lang="en-us")
        output = io.BytesIO()
        sf.write(output, samples, sample_rate, format="WAV")
        return Response(output.getvalue(), media_type="audio/wav")
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc)) from exc

