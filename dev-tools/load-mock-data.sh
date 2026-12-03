#!/bin/bash

set -eu -o pipefail

# Let LDAP time to start in "empty" state
sleep 2

# Only restore data if the healthcheck does not work (to ensure restart keeps working)
if /entrypoint/healthcheck
then
  echo '[INFO] LDAP healthcheck is OK. No action taken, exiting with success.'
  exit 0
fi

echo 'INFO: LDAP healthcheck failed: trying to restore data...'
/entrypoint/restore
echo '[INFO] Data restored with success. Exiting.'
exit 0
