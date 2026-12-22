#!/bin/bash

set -eu -o pipefail

if test -f ./privkey.key && test -f ./ca.crt && test -f ./cert.pem
then
  echo '[INFO] All files are present. No action taken, exiting with success.'
  exit 0
fi

echo '[INFO] Incomplete certificate chain (missing files): generating a new one...'

# Cleaning up to ensure leftovers are not messing up with the chain
rm -f ./*

# LDAP hostname used for local development
ldap_dev_hostname=ldap

# Generate Certificate Request
openssl req \
  -newkey rsa:4096 \
  -nodes \
  -keyout ./privkey.key \
  -out ./ldap.csr \
  -subj "/C=BE/O=JENKINSPROJECT/CN=${ldap_dev_hostname}"

# Generate (self-signed) Certificate Authority
openssl req \
  -newkey rsa:4096 \
  -nodes \
  -keyout ./ca.key \
  -x509 \
  -days 365 \
  -out ./ca.crt \
  -subj "/C=BE/O=JENKINSPROJECT/CN=${ldap_dev_hostname}"

# Sign Certificate Request with the (self-signed) Certificate Authority
openssl x509 -req \
  -in ./ldap.csr \
  -CA ./ca.crt \
  -CAkey ./ca.key \
  -CAcreateserial \
  -out ./cert.pem

# Ensure user 'openldap' is allowed to read the certificate files
chown "$(id -u openldap):$(id -g openldap)" ./*

echo '[INFO] New certificate chain successfully generated. Exiting.'
