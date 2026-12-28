#!/usr/bin/env bash
# Starts NetAlertX and Grafana beside the Wazuh server from the Wazuh lab.
set -euo pipefail

cd "$(dirname "$0")"
stack=${WAZUH_DIR:-$HOME/wazuh-docker}/single-node
if [[ ! -f $stack/lab-passwords.env ]]; then
    echo "Run setup-wazuh.sh from the wazuh-siem-lab repository first." >&2
    exit 1
fi

if [[ ! -f .env ]]; then
    (umask 077
     printf 'GRAFANA_ADMIN_PASSWORD=Lab-%sZ9\n' "$(openssl rand -hex 14)" >.env
     grep '^WAZUH_READER_PASSWORD=' "$stack/lab-passwords.env" >>.env)
fi
# A public certificate, not a secret. It lets Grafana check that it talks to the real Wazuh.
mkdir -p certs
sudo install -m 644 "$stack/config/wazuh_indexer_ssl_certs/root-ca.pem" certs/root-ca.pem

docker compose up -d
address=$(hostname -I | awk '{print $1}')
echo
echo "NetAlertX: http://$address:20211   (set a password now, see README.md)"
echo "Grafana:   http://$address:3000    user admin, password in $PWD/.env"
