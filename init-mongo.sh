#!/bin/bash
set -e

IFS=',' read -ra DBS   <<< "${MONGO_DATABASES}"
IFS=',' read -ra USERS <<< "${MONGO_APP_USERS}"
IFS=',' read -ra PWDS  <<< "${MONGO_APP_PASSWORDS}"

for i in "${!DBS[@]}"; do
  db="${DBS[$i]}"
  user="${USERS[$i]}"
  pwd="${PWDS[$i]}"

  echo "Creating user '${user}' on database '${db}'..."
  mongosh <<EOF
use ${db}
db.createUser({
  user: "${user}",
  pwd:  "${pwd}",
  roles: [{ role: "readWrite", db: "${db}" }]
})
EOF
done
