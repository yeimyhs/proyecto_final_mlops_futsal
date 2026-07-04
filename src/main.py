from fastapi import FastAPI

app = FastAPI(title="VisionAI Futsal API")

@app.get("/")
def read_root():
    return {"status": "ok", "message": "API de Análisis de Futsal activa"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}