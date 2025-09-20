from fastapi import FastAPI
from shared_library_repo.org_internal.greeter import greet

app = FastAPI()

@app.get("/")
def root(name: str = "mundo"):
    return {"message": greet(name)}
