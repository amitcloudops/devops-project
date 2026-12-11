FROM nginx:latest

LABEL server="web" \
      server_name="nginx" \
      version="24.04"

WORKDIR /nginx

COPY index.html /usr/share/nginx/html/

ENV department="IT"
ENV team="devops"

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]