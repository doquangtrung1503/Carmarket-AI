FROM python:3.12-slim

# Cài libgomp1 để XGBoost & scikit-learn chạy ổn định trên Debian slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Hugging Face Spaces chạy container dưới user UID 1000
RUN useradd -m -u 1000 user
USER user

ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR $HOME/app

# Cài đặt thư viện Python trước để tận dụng Docker layer cache
COPY --chown=user:user requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ mã nguồn, CSDL SQLite và mô hình AI đã huấn luyện
COPY --chown=user:user . .

# Đảm bảo thư mục dữ liệu & upload có quyền ghi cho UID 1000
RUN mkdir -p data/uploads

EXPOSE 7860

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]
