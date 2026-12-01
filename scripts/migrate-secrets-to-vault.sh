#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
VAULT_ADDR=${VAULT_ADDR:-http://127.0.0.1:8200}
VAULT_TOKEN=${VAULT_TOKEN:?Définissez VAULT_TOKEN}
KV_MOUNT=${VAULT_KV_MOUNT:-secret}

for cmd in curl python3; do command -v "$cmd" >/dev/null || { echo "Commande requise: $cmd" >&2; exit 1; }; done

curl -fsS -H "X-Vault-Token: $VAULT_TOKEN" "$VAULT_ADDR/v1/sys/mounts" >/dev/null

python3 - "$ROOT_DIR" "$VAULT_ADDR" "$VAULT_TOKEN" "$KV_MOUNT" <<'PY'
import json, os, subprocess, sys
root, addr, token, mount = sys.argv[1:]

def parse(path):
    values = {}
    if not os.path.isfile(path):
        return values
    with open(path, encoding='utf-8') as f:
        for raw in f:
            line = raw.strip()
            if not line or line.startswith('#') or '=' not in line:
                continue
            key, value = line.split('=', 1)
            values[key.strip()] = value.strip().strip('"').strip("'")
    return values

n2f = parse(os.path.join(root, '.env'))
saas = parse(os.path.join(root, '.env.saas'))

sensitive_n2f = {'DB_PASSWORD','SAAS_DB_PASSWORD','SMTP_PASSWORD','ENCRYPTION_PASSWORD','VAULT_DEV_ROOT_TOKEN_ID'}
sensitive_saas = {
    'APP_SECRET_KEY','STRIPE_SECRET_KEY','STRIPE_WEBHOOK_SECRET','NEXT_PUBLIC_STRIPE_PUBLIC_KEY',
    'AXELOR_PASSWORD','SMTP_PASS','SMTP_USER','SMTP_HOST','SMTP_PORT','MAIL_FROM'
}

payloads = {
    'n2f/core': {k:v for k,v in n2f.items() if k in sensitive_n2f},
    'n2f/saas': {k:v for k,v in saas.items() if v},
}

for path, values in payloads.items():
    if not values:
        continue
    url = f'{addr}/v1/{mount}/data/{path}'
    proc = subprocess.run([
        'curl','-fsS','-X','POST',
        '-H',f'X-Vault-Token: {token}',
        '-H','Content-Type: application/json',
        '--data',json.dumps({'data':values}),url
    ], capture_output=True)
    if proc.returncode:
        sys.stderr.write(proc.stderr.decode(errors='replace'))
        sys.exit(proc.returncode)

print('Secrets migrés vers Vault (aucune valeur affichée).')
print('Préfixes:')
print(f'  {mount}/n2f/core')
print(f'  {mount}/n2f/saas')
PY

chmod 700 "$0"
