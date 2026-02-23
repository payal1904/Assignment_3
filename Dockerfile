# Use lightweight nginx image
FROM nginx:alpine
# Copy HTML to nginx web directory
COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css
COPY image.jpg /usr/share/nginx/html/image.jpg


RUN sed -i 's/listen       80;/listen       8085;/' /etc/nginx/conf.d/default.conf

EXPOSE 8085

CMD ["nginx", "-g", "daemon off;"]

