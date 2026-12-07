"""Entry point tại thư mục gốc để chạy nhanh bằng `uvicorn main:app --reload`."""

from backend.main import app

__all__ = ["app"]
