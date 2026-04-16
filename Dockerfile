FROM nginx:alpine as builder

WORKDIR /app

COPY static/index.html /app/

FROM nginx:alpine-slim 

COPY --from=builder /app/index.html /usr/share/nginx/html/index.html

EXPOSE 80