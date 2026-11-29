# OpenLdap

[![](https://img.shields.io/docker/pulls/jenkinsciinfra/ldap?label=jenkinsciinfra%2Fldap&logo=docker&logoColor=white)](https://hub.docker.com/r/jenkinsciinfra/ldap/tags)

OpenLdap docker image used for Jenkins Infrastructure Project
This project defines two docker images, one that run openldap and a second one that run a cron daemon who periodically backup the database

## LDAP Container Setup

### Certificate
This openldap container require valid SSL certificate located in /etc/ldap/ssl where each filename is one of the following variable.

* OPENLDAP_SSL_KEY
* OPENLDAP_SSL_CRT
* OPENLDAP_SSL_CA

### Scripts:
This docker image contains various scripts to run different actions.

Create backup:
`/entrypoint/backup`

HealtchCheck:
`/entrypoint/healthcheck`

Restore backup:
`/entrypoint/restore`

Start slapd:
`/entrypoint/start`

### Configuration Through Environment
This docker image can be configured with some env variable.

#### OPENLDAP_ADMIN_DN
Define openldap admin DN

Default: 'cn=admin,dc=jenkins-ci,dc=org'

#### OPENLDAP_ADMIN_PASSWORD
Define openldap admin password

Default: 's3cr3t'

#### OPENLDAP_BACKUP_PATH
Define openldap backup directory

Default: '/var/backups'

#### OPENLDAP_BACKUP_FILE
Define openldap backup file name.
Filename must end with ldiff

Default: 'backup.latest.ldif'

#### OPENLDAP_DATABASE
Define slapd database name

Default: 'dc=jenkins-ci,dc=org'

#### OPENLDAP_DEBUG_LEVEL
Define slapd loglevel

Default: '256'

#### OPENLDAP_HEALTHCHECK_QUERY
Define the ldap query  used for healthcheck

Default to: 'cn=admins,ou=groups,dc=jenkins-ci,dc=org'

#### OPENLDAP_RESTORE_FILE
Define backup file to restore.

Default: OPENLDAP_BACKUP_FILE

#### OPENLDAP_SSL_KEY
Define ssl private key file name.
This file must be located in /etc/ldap/ssl

Default: 'privkey.key'

#### OPENLDAP_SSL_CRT
Define ssl certificate file name.
This file must be located in /etc/ldap/ssl

Default: 'cert.pem'

#### OPENLDAP_SSL_CA
Define ca certificate file name.
This file must be located in /etc/ldap/ssl

Default: 'ca.pem'


## Local Testing

Requirements:
- Docker Engine with buildx and compose plugins
- Ability to mount local files to the Docker Engine (either in the Docker Desktop VM or direct bind mount to Docker Engine on Linux)

How to:

- Start the LDAP stack with `docker compose up --build --force-recreate -d`.
  - Only 1 container is expected to stay running: `ldap`. The 2 other containers are side-containers used to setup LDAP (1 for TLS certificates generation, another for loading the mock data)
- Stop everything and cleanup data with: `docker compose down -v --remove-orphans`

> [!TIP]
> This Docker Compose stack is not enough to verify major changes but it is a first layer.
> Account App (https://github.com/jenkins-infra/account-app/) and VPN (https://github.com/jenkins-infra/docker-openvpn) are 2 critical consumers of LDAP and should be tested for any major change.

### TODO for Local testing

- Set up pipeline to check the local compose stack as part of automated testing
- Set up accountapp and VPN compose files as part of optionals part of the compose stack

## Links
[Slapd-config](https://www.openldap.org/doc/admin24/runningslapd.html)
