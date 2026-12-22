# Use a pinned, lightweight NGINX Alpine image
FROM nginx:1.27-alpine

# Accept the Git commit SHA during image build
ARG BUILD_SHA=local

# Copy the custom NGINX configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Copy the application homepage
COPY index.html /usr/share/nginx/html/index.html

# Inject the build identifier into the configuration and homepage
RUN sed -i "s/BUILD_SHA_PLACEHOLDER/${BUILD_SHA}/g" /etc/nginx/nginx.conf \
    && sed -i "s/BUILD_SHA_PLACEHOLDER/${BUILD_SHA}/g" /usr/share/nginx/html/index.html

# Prepare writable directories for non-root NGINX
RUN mkdir -p /tmp/client_temp \
    /tmp/proxy_temp \
    /tmp/fastcgi_temp \
    /tmp/uwsgi_temp \
    /tmp/scgi_temp \
    && chown -R 101:101 /usr/share/nginx/html /tmp

# NGINX listens on port 8080
EXPOSE 8080

# Container health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1

# Run NGINX as a non-root user
USER 101:101

# Keep NGINX in the foreground
CMD ["nginx", "-g", "daemon off;"]
