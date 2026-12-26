#!/usr/bin/env bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
VENV="$DIR/certbot-pyenv"
PY="$VENV/bin/python3"
PIP="$VENV/bin/pip3"

for util in "$DIR"/cert_utils/*.bash; do
    source "$util" || exit 1
done
source "$DIR/hooks/post_hook.bash" || exit 1
source "$DIR/.env" || exit 1

DESEC_DOMAIN=$(echo "$DESEC_DOMAIN" | tr -d '\r\n')
DESEC_TOKEN=$(echo "$DESEC_TOKEN" | tr -d '\r\n')
EMAIL=$(echo "$EMAIL" | tr -d '\r\n')
CERTBOT_NAME=$(echo "$CERTBOT_NAME" | tr -d '\r\n')

SUB_DOMAINS=$(echo "$SUB_DOMAINS" | tr -d '\r\n')
SUB_DOMAINS=$(append_domain "$SUB_DOMAINS" "$DESEC_DOMAIN")

FORCE_CREATE=false

for arg in "$@"; do
  [[ "$arg" == "-f" || "$arg" == "--force" ]] && FORCE_CREATE=true
done

enable_venv "$VENV" "$PIP" "$DIR"

if ! "$FORCE_CREATE" && ! is_cert_expired "$DESEC_DOMAIN" "$DIR" "$CERTBOT_NAME"; then
    exit 0
fi

if create_cert "$PY" "$DESEC_TOKEN" "$DESEC_DOMAIN" "$SUB_DOMAINS" "$EMAIL" "$DIR" "$CERTBOT_NAME" "$FORCE_CREATE"; then
    post_hook "$VENV"
else
    exit $?
fi
