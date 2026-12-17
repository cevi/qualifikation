FROM nginx:alpine

# Pull Alpine security fixes that are newer than the upstream image
# (e.g. busybox CVE-2026-140044, CVE-2026-38754 in nginx:alpine of 9 Dec 2026).
RUN apk upgrade --no-cache

# Configure nginx
COPY docker/default.conf /etc/nginx/conf.d
COPY . /var/www/html/
