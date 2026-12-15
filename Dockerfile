FROM nginx:alpine

LABEL maintainer="jerry"

RUN apk add --no-cache openssl

COPY public/ /usr/share/nginx/html/
COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template
COPY scripts/05-generate-cert.sh /docker-entrypoint.d/05-generate-cert.sh
RUN chmod +x /docker-entrypoint.d/05-generate-cert.sh

# Upstreams are container names on the shared orbit-net network
ENV ORBIT_FRONTEND_UPSTREAM=http://frontend-app:80 \
    ORBIT_BACKEND_UPSTREAM=http://backend-app:5000 \
    # RUNNERS_FRONTEND_UPSTREAM=http://runners-frontend:80 \
    # RUNNERS_BACKEND_UPSTREAM=http://runners-backend:5000

EXPOSE 80 443
