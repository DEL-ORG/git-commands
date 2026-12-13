FROM nginx:alpine

ADD index.html /usr/share/nginx/html/index.html

USER root

EXPOSE 99999

CMD ["nginx", "-g", "daemon off;"]