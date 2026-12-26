FROM nginx:stable-alpine
COPY web/index.html /usr/share/nginx/html/index.html
EXPOSE 80
