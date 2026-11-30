"""Application entry point.

Run locally with: ``uvicorn app.main:app --reload``
"""

from fastapi import FastAPI

from app import __version__
from app.api.health import router as health_router
from app.api.v1.router import api_router
from app.core.config import get_settings


def create_app() -> FastAPI:
    """Build the FastAPI application.

    A factory instead of a module-level instance lets tests build a fresh
    app with their own settings and dependency overrides.
    """
    settings = get_settings()

    app = FastAPI(
        title=settings.app_name,
        version=__version__,
        description="Loan collections and notification automation platform.",
    )
    app.include_router(health_router)
    app.include_router(api_router)
    return app


app = create_app()
