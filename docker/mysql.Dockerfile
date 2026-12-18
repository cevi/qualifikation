FROM mysql:8.4

COPY docker/entrypoint-mysql.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

COPY docker/my.cnf /etc/mysql/my.cnf

# mysqladmin ping succeeds as soon as the server answers, even without credentials.
HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
    CMD mysqladmin ping --silent || exit 1

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
