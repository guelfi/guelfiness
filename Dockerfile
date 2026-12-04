FROM nginx:1.30.8-alpine3.24-slim@sha256:e9eaa7298465eab06d618c51556fdcf3fb5061f9ff40bd28ee898fbd7ee7f900

# Preserva a configuração oficial do nginx (/etc/nginx/conf.d/default.conf) caso apk upgrade atualize o pacote nginx do Alpine
RUN cp -a /etc/nginx /tmp/nginx-orig \
    && apk upgrade --no-cache \
    && rm -rf /etc/nginx && mv /tmp/nginx-orig /etc/nginx \
    && mkdir -p /run/nginx \
    && apk info -vv | sort

COPY . /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
