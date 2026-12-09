FROM mysql:8.0
LABEL This is database for schoolworks project
COPY init.sql /docker-entrypoint-initdb.d/01-init.sql
EXPOSE 3306
