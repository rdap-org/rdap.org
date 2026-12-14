FROM gbxyz/openswoole:php86-resolute

RUN apt -qqq install php8.6-redis

WORKDIR /app

COPY . .

RUN composer --quiet install

RUN rm -rf composer.json composer.lock
