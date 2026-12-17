FROM php:8.2-apache
COPY . /var/www/html/
EXPOSE 80
CMD P=${PORT:-80}; sed -i "s/^Listen [0-9]*/Listen $P/" /etc/apache2/ports.conf; sed -i "s/<VirtualHost \*:[0-9]*>/<VirtualHost *:$P>/" /etc/apache2/sites-available/000-default.conf; exec apache2-foreground