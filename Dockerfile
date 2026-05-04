# Stage 1: build
FROM alpine:3.20 AS builder

WORKDIR /app
COPY index.html .

# Stage 2: production
FROM nginx:alpine

LABEL author="Docker Task Author" \
      version="1.0" \
      description="Production-ready Docker task"

# Create nginx config directory and set permissions
RUN mkdir -p /var/cache/nginx /var/log/nginx && \
    chown -R nginx:nginx /var/cache/nginx /var/log/nginx /usr/share/nginx/html

# Copy static files from builder
COPY --from=builder /app/index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Run as nginx user (already exists in nginx image)
USER nginx