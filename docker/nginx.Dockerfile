FROM nginx:alpine

# Install Alpine security fixes published after the base image was built.
RUN apk upgrade --no-cache

# Configure nginx
COPY docker/default.conf /etc/nginx/conf.d
COPY . /var/www/html/
