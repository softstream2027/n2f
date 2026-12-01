#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
VAULT_ADDR=${VAULT_ADDR:-http://127.0.0.1:8200}
VAULT_TOKEN=${VAULT_TOKEN:?Définissez VAULT_TOKEN}
KV_MOUNT=${VAULT_KV_MOUNT:-secret}

fetch_secret() {
  local path=$1
  curl -fsS -H "X-Vault-Token: $VAULT_TOKEN" "$VAULT_ADDR/v1/$KV_MOUNT/data/$path" |
    python3 -c 'import json,sys; print(json.dumps(json.load(sys.stdin)["data"]["data"]))'
}

core=$(fetch_secret n2f/core)
saas=$(fetch_secret n2f/saas)

python3 - "$ROOT_DIR/.env" "$ROOT_DIR/.env.saas" "$ROOT_DIR/.env.vault" "$ROOT_DIR/.env.saas.vault" "$core" "$saas" <<'PY'
import json, os, sys
core_source, saas_source, core_path, saas_path, core_json, saas_json = sys.argv[1:]

def parse(path):
    values = {}
    if os.path.isfile(path):
        with open(path, encoding='utf-8') as f:
            for raw in f:
                line = raw.strip()
                if line and not line.startswith('#') and '=' in line:
                    key, value = line.split('=', 1)
                    values[key.strip()] = value.strip().strip('"').strip("'")
    return values

def write(path, values):
    with open(path, 'w', encoding='utf-8') as f:
        f.write(''.join(f'{k}={v}\n' for k, v in values.items()))
    os.chmod(path, 0o600)

core = parse(core_source)
core.update(json.loads(core_json))
if 'DB_PASSWORD' in core:
    core['PGPASSWORD'] = core['DB_PASSWORD']
    core['POSTGRES_PASSWORD'] = core['DB_PASSWORD']
if 'SAAS_DB_PASSWORD' in core:
    core['SAAS_POSTGRES_PASSWORD'] = core['SAAS_DB_PASSWORD']
write(core_path, core)

saas = parse(saas_source)
saas.update(json.loads(saas_json))
if 'SAAS_DB_PASSWORD' in saas:
    saas['POSTGRES_PASSWORD'] = saas['SAAS_DB_PASSWORD']
if {'SAAS_DB_USER','SAAS_DB_PASSWORD','SAAS_DB_NAME'} <= saas.keys():
    saas['DATABASE_URL'] = f"postgresql://{saas['SAAS_DB_USER']}:{saas['SAAS_DB_PASSWORD']}@saas-db:5432/{saas['SAAS_DB_NAME']}?schema=public"
write(saas_path, saas)
PY
