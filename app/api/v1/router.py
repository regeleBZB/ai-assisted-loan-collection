"""Version 1 of the public API.

Each module's router is mounted here as it is built, e.g.
``api_router.include_router(loans_router)``.
"""

from fastapi import APIRouter

api_router = APIRouter(prefix="/v1")
