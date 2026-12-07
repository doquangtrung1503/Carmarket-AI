---
title: CarMarket AI
emoji: 🚗
colorFrom: blue
colorTo: indigo
sdk: docker
app_port: 7860
pinned: false
---

# CarMarket AI — Nền tảng mua bán xe ô tô cũ thông minh

Ứng dụng web Full-Stack tích hợp 3 dịch vụ AI:
1. **Định giá xe tự động (`ai_services/price_predictor.py`)**: XGBoost Regressor (5-Fold CV, R² = 0.7394) dự đoán giá đề xuất, khoảng giá tin cậy và đánh giá `Giá hời` / `Giá hợp lý` / `Giá cao`.
2. **Gợi ý xe tương tự (`ai_services/recommender.py`)**: Content-Based Filtering dùng Cosine Similarity phản hồi < 2ms.
3. **Trợ lý AI Chatbot (`ai_services/chatbot.py`)**: Gemini Function Calling truy vấn trực tiếp kho xe SQLite (5.073 xe thật) kèm Guardrails chống bịa đặt.

## Tài khoản Demo (có sẵn nút đăng nhập nhanh trên giao diện)
- **Người mua (Buyer)**: `buyer@carmarket.ai` / `Buyer@123`
- **Người bán (Seller)**: `showroom@carmarket.ai` / `Seller@123`
- **Quản trị viên (Admin)**: `admin@carmarket.ai` / `Admin@123`

## Kích hoạt Chatbot AI trên Hugging Face Spaces
Vào **Settings → Variables and secrets → New secret** và thêm:
- Name: `GEMINI_API_KEY`
- Value: API key lấy miễn phí tại Google AI Studio
