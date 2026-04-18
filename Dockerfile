# ── Build stage: lint HTML ─────────────────────────────────────────────────────
FROM node:20-alpine AS lint
WORKDIR /app
COPY Autonomous-AI-SOAR-Platform/AI-Resume-Analyzer/web/ ./web/
RUN npm install -g htmlhint && htmlhint web/index.html

# ── Final stage: Nginx serving the frontend ────────────────────────────────────
FROM nginx:alpine
LABEL org.opencontainers.image.source="https://github.com/YOUR_ORG/YOUR_REPO"
LABEL org.opencontainers.image.description="AI Resume Analyzer — static frontend"

COPY --from=lint /app/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
