FROM nginx:alpine

ADD index.html /usr/share/nginx/html/index.html

EXPOSE 99999

CMD ["nginx", "-g", "daemon off;"]