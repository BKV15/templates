#!/usr/bin/env bash
echo "Creating mongo users..."
mongo --authenticationDatabase admin --host localhost \
-u $MONGO_INITDB_ROOT_USERNAME -p $MONGO_INITDB_ROOT_PASSWORD \
$DB_NAME --eval \
"db.createUser({user: '$MONGO_INITDB_DEV_USERNAME', pwd: '$MONGO_INITDB_DEV_PASSWORD', roles: [{role: 'readWrite', db: '$DB_NAME'}]});"
echo "Mongo users created."
