create_cert(){
    local py="$1"
    local desec_token="$2"
    local desec_domain="$3"
    local desec_subdomains="$4"
    local email="$5"
    local dir="$6"
    local certbot_name="$7"
    local is_force_create="$8"
    local certbot_dir="$dir/$certbot_name"

    if "$is_force_create"; then
        echo "force deleting existing certificate(s)..."
        rm -rf "$certbot_dir"
    fi

    mkdir -p "$certbot_dir"/{config,work,logs}

    local ini_file_loc="$certbot_dir/config/$desec_domain.ini"

    echo "dns_desec_token = $desec_token" > "$ini_file_loc"
    chmod 600 "$ini_file_loc"

    certbot certonly \
        --authenticator dns-desec \
        --config-dir "$certbot_dir/config" \
        --work-dir "$certbot_dir/work" \
        --logs-dir "$certbot_dir/logs" \
        --dns-desec-credentials "$ini_file_loc" \
        -d "$desec_domain" \
        -d "$desec_subdomains" \
        --email "$email" \
        --dns-desec-propagation-seconds 300 \
        --non-interactive \
        --agree-tos
}