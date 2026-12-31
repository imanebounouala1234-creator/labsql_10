#!/bin/bash

# Variables (définissez MYSQL_PWD dans votre environnement)
DB_USER="root"
SOURCE_DB="universite_dev"
TARGET_DB="universite_prod"

# 1. Dump complet de la base de développement
mysqldump -u "$DB_USER" -p"$MYSQL_PWD" \
    --routines --triggers --events \
    --single-transaction \
    "$SOURCE_DB" > universite_dev_full.sql

# 2. Import dans la base de production
mysql -u "$DB_USER" -p"$MYSQL_PWD" "$TARGET_DB" < universite_dev_full.sql

# 3. Export CSV des inscriptions
mysql -u "$DB_USER" -p"$MYSQL_PWD" "$SOURCE_DB" -e "
    SELECT * INTO OUTFILE '/tmp/ins.csv'
    FIELDS TERMINATED BY ','
    OPTIONALLY ENCLOSED BY '\"'
    LINES TERMINATED BY '\n'
    FROM INSCRIPTION;
"

echo "Migration et export CSV terminés."
