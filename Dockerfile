FROM nginx:1.27-alpine
COPY web/index.html /usr/share/nginx/html/index.html
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -q -O /dev/null http://<scrubbed-url-domain> || exit 1
