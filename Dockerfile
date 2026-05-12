FROM nginx:alpine

LABEL maintainer="praveen-ct" \
 project="devops2exp" \
 description="Tripillar Solutions static website served via Nginx"

RUN rm -rf /usr/share/nginx/html/*

COPY src/main/resources/index.html /usr/share/nginx/html/index.html
COPY src/main/resources/styles.css /usr/share/nginx/html/styles.css
COPY src/main/resources/logo.jpeg /usr/share/nginx/html/logo.jpeg

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]