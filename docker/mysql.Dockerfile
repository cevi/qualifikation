# MySQL 8.4 LTS (official image). mysql/mysql-server stopped receiving updates in
# January 2023 (8.0.32), and the 8.0 line reached end of life in April 2026.
FROM mysql:8.4

COPY docker/entrypoint-mysql.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

COPY docker/my.cnf /etc/mysql/my.cnf

# mysql/mysql-server shipped a HEALTHCHECK, the official image does not.
# mysqladmin ping succeeds as soon as the server answers, even without credentials.
HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
    CMD mysqladmin ping --silent || exit 1

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
