FROM nginxinc/nginx-unprivileged:alpine
USER root
RUN apk upgrade && apk upgrade && rm -rf /var/cache/apk/*
USER 101
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 8080
