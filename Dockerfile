FROM httpd:2.4.72-alpine
ARG VERSION
ENV VERSION=$VERSION

RUN apk add bash
RUN sed -i 's/^#\(LoadModule rewrite_module \)/\1/' /usr/local/apache2/conf/httpd.conf
RUN echo "Include conf/vhost.conf" >> /usr/local/apache2/conf/httpd.conf
COPY vhost.conf /usr/local/apache2/conf/
RUN rm /usr/local/apache2/htdocs/*
COPY _info.json /usr/local/apache2/htdocs/

COPY start.sh /usr/bin/

CMD ["start.sh"]