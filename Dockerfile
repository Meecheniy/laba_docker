FROM nginx:latest

COPY debian.list /etc/apt/sources.list.d/debian.list

RUN apt update && \
    apt upgrade -y && \
    apt install -y nginx && \
    apt clean && \
    rm -rf /var/www/* && \
    mkdir -p /var/www/company.com/img

COPY index.html /var/www/company.com/index.html

COPY img.jpg /var/www/company.com/img/img.jpg

RUN chmod -R 754 /var/www/company.com/

RUN useradd danila && \
    groupadd ivanov && \
    usermod -aG ivanov danila && \
    chown -R danila:ivanov /var/www/company.com/

RUN sed -i 's|/usr/share/nginx/html|/var/www/company.com|g' /etc/nginx/conf.d/default.conf && \
    sed -i 's|user  nginx;|user  danila;|g' /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
