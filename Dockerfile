FROM docker.io/wachira90/tlp-hrms-api:stage1

WORKDIR /var/www

COPY . .

RUN composer update

RUN composer install

EXPOSE 8080

CMD ["php","artisan","serve","--host=0.0.0.0","--port=8080"]
