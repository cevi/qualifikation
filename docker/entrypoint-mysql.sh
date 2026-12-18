#!/bin/sh

# No `set -e`: the production env file has a line that sh cannot parse, and
# that must not stop the database from starting.
set -o allexport
. "$ENV_FILE_PATH"
set +o allexport

# Rename environment variables to match the ones used by the MySQL image
export MYSQL_ROOT_PASSWORD=$DB_ROOT_PASSWORD
export MYSQL_DATABASE=$DB_DATABASE
export MYSQL_USER=$DB_USERNAME
export MYSQL_PASSWORD=$DB_PASSWORD
export MYSQL_ALLOW_EMPTY_PASSWORD=1
export MYSQL_ROOT_HOST="%"

# Hand over to the official entrypoint. It must be exec'd, not sourced: when
# sourced, docker-entrypoint.sh of the official image only defines its
# functions and never starts mysqld.
exec docker-entrypoint.sh mysqld
