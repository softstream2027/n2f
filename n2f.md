-------------------------------------------------------------Installation a zero-----------------------------------------------------------------------------------
ssh -i ~/.ssh/mekkaoui.pem ubuntu@83.228.244.59
cd /mnt/data/n2f/
ls -la
docker compose stop
docker compose rm
docker compose ps
sudo systemctl stop docker docker.socket
sudo systemctl stop containerd
cd /mnt/data
ls -la

sudo find . -mindepth 1 -maxdepth 1 ! -name backups -exec rm -rf {} +

ls -la

https://manager.infomaniak.com/v3/2438591/ng/admin3/cloud/63038/dashboard
n2f2026@outlook.fr
Chaima!!!
Réinitialiser le serveur
Importer une clé publique
ssh-rsa AAAAB....(/home/audaxis/Documents/axelor/Chaima/p.txt)

ssh-keygen -f "/home/audaxis/.ssh/known_hosts" -R "83.228.244.59"
ssh -i ~/.ssh/mekkaoui.pem ubuntu@83.228.244.59
cd /mnt/data
df -h
sudo chown -R ubuntu:ubuntu /mnt/data
sudo chown ubuntu:ubuntu /mnt/data/mobile-n2f
------------------------------------------------------------------------------------------------------------------------------------------------
# n2f
git clone https://github.com/softstream2027/n2f.git
cd n2f/
ls -la
# cp .env.example .env
nano .env.saas

nano .env

AXELOR_PASSWORD=Soft!!...
AI_API_KEY=gsk_...

---------------------------------------avec ansible---------------------------------------------------------------------------------------------------------
sudo apt update
sudo apt install -y ansible-core


cd /mnt/data/n2f/ansible


  export GITLAB_TOKEN='glpat-DBt_yMzkhQfzpfQD8dVw-WM6MQpvOjEKdToxcWV2cA8.01.171909ogb'
export GIT_TOKEN=''

ansible-playbook -i inventory.ini install-n2f.yml -K \
  -e n2f_reset_all=true \
  -e n2f_reset_saas=true \
  -e n2f_reset_redis=true \
  -e n2f_confirm_reset=OUI \
  -e n2f_git_update=true \
  -e n2f_run_delete_all=true \
  -e n2f_confirm_delete=OUI \
  -e "n2f_gitlab_token=${GITLAB_TOKEN}" \
  -e "n2f_git_token=${GIT_TOKEN}"
  
  -------------------
  cd /mnt/data/n2f
export TELEGRAM_BOT_TOKEN=$(grep -E '^TELEGRAM_BOT_TOKEN=' .env | cut -d= -f2- | tr -d "\"'\r")
export TELEGRAM_WEBHOOK_SECRET=$(grep -E '^TELEGRAM_WEBHOOK_SECRET=' .env | cut -d= -f2- | tr -d "\"'\r")
echo ${#TELEGRAM_BOT_TOKEN} ${#TELEGRAM_WEBHOOK_SECRET}
46 64
ubuntu@ov-b9bf2c:/mnt/data/n2f$ curl -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/setWebhook"   -d "url=https://taysirflow.duckdns.org//telegram/webhook"   -d "secret_token=$TELEGRAM_WEBHOOK_SECRET"   -d 'allowed_updates=["message"]'
{"ok":true,"result":true,"description":"Webhook was set"}ubuntu@ov-b9bf2c:/mnt/data/n2f$ 



export AGENT_ADMIN_API_KEY=$(grep -E '^AGENT_ADMIN_API_KEY=' .env | cut -d= -f2- | tr -d "\"'\r")

curl -X PUT http://localhost:3001/api/v1/telegram/links \
  -H "X-API-Key: $AGENT_ADMIN_API_KEY" -H "Content-Type: application/json" \
  -d '{"telegramUserId": 9181961283, "employeeId": 19, "label": "Admin Test"}'
  
  curl -s http://localhost:3001/api/v1/telegram/links -H "X-API-Key: $AGENT_ADMIN_API_KEY"
  
  ---------------------
  
  ansible-playbook -i inventory.ini install-n2f.yml -K \
  -e n2f_reset_all=true \
  -e n2f_reset_saas=true \
  -e n2f_reset_redis=true \
  -e n2f_confirm_reset=OUI \
  -e n2f_git_update=true \
  -e n2f_run_delete_all=true \
  -e n2f_confirm_delete=OUI
  
  
   GITLAB_TOKEN='glpat-DBt_yMzkhQfzpfQD8dVw-WM6MQpvOjEKdToxcWV2cA8.01.171909ogb' GIT_TOKEN='' ./Rebuild.sh
   
   cd /mnt/data/n2f/ansible

GITLAB_TOKEN='glpat-DBt_yMzkhQfzpfQD8dVw-WM6MQpvOjEKdToxcWV2cA8.01.171909ogb'  \
GIT_TOKEN='votre_token_github' \
ansible-playbook -i inventory.ini install-n2f.yml -K \
  -e n2f_reset_all=true \
  -e n2f_reset_saas=true \
  -e n2f_reset_redis=true \
  -e n2f_confirm_reset=OUI \
  -e n2f_git_update=true \
  -e n2f_run_delete_all=true \
  -e n2f_confirm_delete=OUI \
  -e n2f_gitlab_token="$GITLAB_TOKEN" \
  -e n2f_git_token="$GIT_TOKEN"
  
  
   http://n2f-agent-ai:3001
   
  ------------------------------------------------------------------------------------------------------------------------------------------------

  
    mail axelor smtp.gmail.com
    activer email smtp dasn axelor : Compte par défaut Compte par défaut ssl smtp.gmail.com
 
   https://taysirflow.duckdns.org/#/ds/mail.root.email.conf.mail.account/list/1
   
 https://taysirflow.duckdns.org/#/ds/birt.print.conf.birt.templates/edit/47
    
birt expense

  pwd axelor
  
  https://taysirflow.duckdns.org/#/ds/meta.jobs/edit/9
https://taysirflow.duckdns.org/#/ds/admin.root.templating.template/edit/4
 
 mobile app : 
 sudo chown ubuntu:ubuntu /mnt/data/mobile-n2f
 
 cd  /home/audaxis/Documents/axelor/Chaima/softstream-mobile/app/build/intermediates/apk/debug
 
 sudo chown ubuntu:ubuntu /mnt/data/mobile-n2f
 
 scp -i ~/.ssh/mekkaoui.pem  /home/audaxis/Documents/axelor/Chaima/n2f-mobile/dist/n2f-store-v9.0.10-108.apk  ubuntu@83.228.244.59:/mnt/data/mobile-n2f/app-n2f.apk


 
scp -i ~/.ssh/mekkaoui.pem /home/audaxis/Documents/axelor/Chaima/softstream-mobile/app/build/intermediates/apk/debug/app-debug.apk   ubuntu@83.228.244.59:/mnt/data/mobile-n2f/app-n2f.apk



 cd  /home/audaxis/Documents/axelor/Chaima/bba/n2f-mobile/android/app/build/outputs/apk/dev/debug
scp -i ~/.ssh/mekkaoui.pem /home/audaxis/Documents/axelor/Chaima/bba/n2f-mobile/android/app/build/outputs/apk/dev/debug/app-dev-debug.apk  ubuntu@83.228.244.59:/mnt/data/mobile-n2f/app-n2f.apk


scp -i ~/.ssh/mekkaoui.pem  /home/audaxis/Documents/axelor/Chaima/bba/n2f-mobile/dist/n2f-store-v9.0.10-73.apk  ubuntu@83.228.244.59:/mnt/data/mobile-n2f/app-n2f.apk

  ----------------------------------------------------------------------------------------------------------------
  AI Images

scp -i ~/.ssh/mekkaoui.pem  /home/audaxis/Documents/axelor/Chaima/n2f/ticket_resto.jpeg ubuntu@83.228.244.59:/tmp/

cd /mnt/data/n2f
API_KEY=$(docker compose exec -T n2f-agent-ai sh -c 'printf %s "$AGENT_API_KEY"')
 
curl -sS -w '\nHTTP %{http_code}\n' -X POST http://localhost:3001/api/v1/expenses/scan \
  -H "X-API-Key: $API_KEY" \
  -F "file=@/tmp/ticket_resto.jpeg;type=image/jpeg"
  
--->

{"draft":{"expenseDate":"2026-07-28","merchantName":"Amavita","merchantCity":"Montreux","category":"Autre","currency":"CHF","totalAmount":93.85,"taxAmount":7.03,
"untaxedAmount":null,"taxRate":8.1,"paymentMethod":"Visa Debit","invoiceNumber":null,"description":"Vichy Minéral 89, La Roche Posay Anthelios","confidence":0.95,
"missingFields":[],"validationWarnings":[],"policyWarnings":[]},"provider":"gemini","filename":"ticket_resto.jpeg","pages":1}


scp -i ~/.ssh/mekkaoui.pem  /home/audaxis/Documents/axelor/Chaima/n2f/Facture.pdf ubuntu@83.228.244.59:/tmp/


 
  
  curl -sS -w '\nHTTP %{http_code}\n' -X POST http://localhost:3001/api/v1/expenses/scan   -H "X-API-Key: $API_KEY"   -F "file=@/tmp/Facture.pdf;type=application/pdf"
  
{"draft":{"expenseDate":"2026-10-27","merchantName":"Infomaniak Network SA","merchantCity":"Genève","category":"Telecom","currency":"EUR","totalAmount":81.00,"taxAmount":0.0,"untaxedAmount":81.00,"taxRate":0.0,"paymentMethod":"Carte de crédit (Visa)","invoiceNumber":"8473293","description":"Serveur Cloud 4 CPU, 12 Go RAM, 250 Go de stockage","confidence":0.95,"missingFields":[],"validationWarnings":[],"policyWarnings":[]},"provider":"gemini","filename":"Facture.pdf","pages":1}

HTTP 200


  ----------------------------------------------------------------------------------------------------------------
  curl -sS -w '\nHTTP %{http_code}\n' -X POST http://localhost:3001/api/v1/expenses/scan \
  -H "X-API-Key: $API_KEY" \
  -F "file=@/tmp/Facture.pdf;type=application/pdf"  -o /tmp/scan.json
  
  python3 -m json.tool /tmp/scan.json
  
  
  ----------------------------------------------------------------------------------------------------------------
  AI

  API_KEY=$(docker compose exec -T n2f-agent-ai sh -c 'printf %s "$AGENT_API_KEY"')
 
  curl -X POST http://localhost:3001/api/v1/chat   -H 'Content-Type: application/json'   -H "X-API-Key: $API_KEY"   -d '{"message":"Liste les détails des notes de frais pour tous"}'

{"answer":"Voici les trois notes de frais existantes :\n\n| # | 
ID | Employé | Période | Statut | Montant HT | Montant TVA | Montant TTC | Devise | Date d’envoi |\n|
---|----|---------|---------|--------|------------|-------------|------------|--------|--------------|\n| 
1 | 3 | T0078 – Bassem Ben Abbès | 11/AF2026 | Brouillon | 0,00 € | 0,00 € | 0,00 € | CHF | – |\n| 
2 | 2 | T0078 – Bassem Ben Abbès | 12/AF2026 | Brouillon | 92,51 € | 7,49 € | 100,00 € | CHF | – |\n| 
3 | 1 | T0067 – Admin            | 10/AF2026 | Validée   | 150,00 € | 0,00 € | 150,00 € | EUR | 12/12/2026 |\n
\n*Les montants sont indiqués en devise de la note (CHF ou EUR).  
\nLes dates d’envoi sont nulles sauf pour la note #1 qui a été envoyée le 12/12/2026.*",
"conversationId":"47744172-9231-48e9-aef0-0bb048a485e3","provider":"groq"}
------------------------------------------------------------------------------------------------------------------------------------------

 curl -X POST http://localhost:3001/api/v1/expenses/scan   -H "X-API-Key: $API_KEY"   -F "file=@ticket_resto.jpeg;type=image/jpeg"   -F "create=true" -F "confirm=true" -F "employeeId=19" -F "expenseProductId=43" -F "expenseId=1"

{"draft":{"expenseDate":"2026-07-28","merchantName":"Amavita","merchantCity":"Montreux","category":"Fournitures","currency":"CHF","totalAmount":93.85,"taxAmount":7.03,"untaxedAmount":86.82,"taxRate":8.1,
"paymentMethod":"Visa Debit","invoiceNumber":null,"description":"Vichy Minéral 89, La Roche Posay Anthelios","confidence":0.95,"missingFields":[],"validationWarnings":[],"policyWarnings":[]},
"provider":"gemini","filename":"ticket_resto.jpeg","pages":1,"creation":{"requested":true,"confirmed":true,"created":true,"expenseLineId":11,"expenseId":1,"status":"attached",
"message":"[{\"text\":\"✅ Mise à jour réussie de la note de frais.\\n\\n{\\n  \\\"version\\\": 10,\\n  \\\"expenseId\\\": 1\\n}\"}]","missingParameters":[]}} 





---------------
curl -X POST http://localhost:3001/api/v1/expenses/scan \
  -H "X-API-Key: $API_KEY" \
  -F "file=@ticket_resto.jpeg;type=image/jpeg" \
  -F "create=true" \
-F "confirm=true" \
-F "employeeId=19" \
-F "expenseProductId=43" \
-F "expenseId=1"
  
  
  -----------------------------------------------------------------------------------
  
  ansible-playbook -i inventory.ini install-n2f.yml -K \
  -e n2f_reset_all=true \
  -e n2f_reset_saas=true \
  -e n2f_reset_redis=true \
  -e n2f_confirm_reset=OUI \
  -e n2f_git_update=true
  
  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  ansible-playbook -i inventory.ini install-n2f.yml -K \
  -e n2f_reset_all=true \
  -e n2f_reset_saas=true \
  -e n2f_reset_redis=true \
  -e n2f_confirm_reset=OUI
  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  ttc=ht*(1+19/100)
  https://taysirflow.duckdns.org/#/ds/mail.root.email.conf.mail.account/edit
  

 
 
 -----------------------------------------------------------------
    exit
    cd /mnt/data/n2f
 docker compose exec -T db psql -U sbsoft2026 -d sbsoft2026 -v ON_ERROR_STOP=1 < delete_all.sql
  
------------------------------------------------------------------------------------------------------------------------------------------------

 
code societer=matricule fiscal de tiers
email officiel de chaima
nom officiel de societer chaima


  
---------------------------------------a chaque modif de code source---------------------------------------------------------------------------------------------------------

cd /mnt/data/n2f
./Rebuild.sh 

ou bien:

docker compose stop
docker compose rm app
docker rmi n2f:1.1.0

docker builder prune -af          # supprime tout le cache de build
  # docker image prune -f             # supprime les images sans nom (dangling)
  # docker image prune -a -f          # supprime toutes les images non utilisées par un conteneur


docker build --no-cache  --build-arg ADDITIONAL_MODULES=""   -t n2f:1.1.0 .


docker compose up -d

docker compose logs -f app
----------------------------------------------
 
 docker compose stop app
docker compose rm -f app
docker build --build-arg ADDITIONAL_MODULES="" -t n2f:1.1.0 .
docker compose up -d
docker image prune -f
docker builder prune -f --keep-storage 5GB   # garde 5 Go de cache utile
docker compose logs -f app

ou

docker compose stop app
docker compose rm -f app
docker build --build-arg ADDITIONAL_MODULES="" -t n2f:1.1.0 .
docker compose up -d app
docker image prune -f
docker builder prune -f --keep-storage 5GB
docker compose logs -f app


----------------------------------------------

---------------------------------------si besoin de reset delete DB---------------------------------------------------------------------------------------------------------

sudo rm -rf /mnt/data/postgres-data/*
sudo rm -rf /mnt/data/postgres-data/
sudo mkdir -p /mnt/data/axelor-data /mnt/data/postgres-data
sudo chown -R 1000:1000 /mnt/data/axelor-data
sudo chown -R 999:999 /mnt/data/postgres-data

 
 
docker compose stop saas-db
sudo rm -rf /mnt/data/saas-postgres-data/*
docker compose up -d saas-db
docker compose exec backend npx prisma migrate reset --force
docker compose exec backend npx prisma db push
docker compose restart backend

docker compose pull backend
docker compose up -d --force-recreate backend

docker compose pull backend
docker compose up -d --force-recreate backend

docker compose pull frontend
docker compose up -d --force-recreate frontend

docker compose exec  db psql -U sbsoft2026 -d sbsoft2026

---------------------------------------sans ansible---------------------------------------------------------------------------------------------------------

----------------------------------------------------------si besoin de commit--------------------------------------------------------------------------------------
git config --global user.name "softstream2027"
git config --global user.email "softstream2027@gmail.com"
ssh -T git@github.com
ssh-keygen -t ed25519 -C "softstream2027@gmail.com"
cat ~/.ssh/id_ed25519.pub
https://github.com/settings/keys
Ajoutez la clé publique (~/.ssh/id_ed25519.pub) sur GitHub : Settings > SSH and GPG keys > New SSH key.
git remote set-url origin git@github.com:softstream2027/n2f.git
ssh -T git@github.com
------------------------------------------------------------------------------------------------------------------------------------------------
cd /mnt/data
sudo apt update
sudo apt install docker.io -y
sudo usermod -aG docker $USER
newgrp docker
sudo docker system prune -a --volumes -f

sudo mkdir -p /mnt/data/docker
sudo rsync -aHAX --info=progress2 /var/lib/docker/ /mnt/data/docker/
sudo systemctl stop docker
sudo mkdir -p /etc/docker

echo '{ "data-root": "/mnt/data/docker" }' | sudo tee /etc/docker/daemon.json
sudo nano /etc/docker/daemon.json

{
  "data-root": "/mnt/data/docker"
}

df -h /
sudo systemctl start docker
docker info | grep -E "Docker Root Dir|Storage Driver"
docker ps -a
docker images
docker info | grep "Docker Root Dir"
sudo rm -rf /var/lib/docker
df -h /

rm -f ~/.docker/cli-plugins/docker-buildx
sudo rm -f /usr/local/lib/docker/cli-plugins/docker-buildx
sudo apt install --reinstall -y docker-buildx
docker buildx version

------------------------------------------------------
installer que dasn /mnt/data
sudo systemctl stop docker docker.socket containerd
sudo mkdir -p /mnt/data/containerd
sudo rsync -aHAX --info=progress2 /var/lib/containerd/ /mnt/data/containerd/
sudo mkdir -p /etc/containerd
echo 'root = "/mnt/data/containerd"' | sudo tee /etc/containerd/config.toml
sudo systemctl start containerd docker
sudo ctr version >/dev/null 2>&1; sudo containerd config dump | grep -E '^root|^state'
docker images
docker ps -a
sudo du -sh /var/lib/containerd /mnt/data/containerd
sudo rm -rf /var/lib/containerd
df -h /

cd /mnt/data/n2f
chmod 600 .env .env.saas
------------------------------------------------------
# Build  v9.2.0 version

docker build --no-cache  --build-arg ADDITIONAL_MODULES=""   -t n2f:1.1.0 .
ou
docker build  --build-arg ADDITIONAL_MODULES=""  -t n2f:1.1.0 .

docker images
sudo mkdir -p /mnt/data/axelor-data /mnt/data/postgres-data
sudo chown -R 1000:1000 /mnt/data/axelor-data
sudo apt install -y docker-compose-v2
docker compose down
sudo rm -rf /mnt/data/postgres-data/*
sudo chown -R 999:999 /mnt/data/postgres-data

docker compose up -d

docker compose logs -f app
docker compose logs db
docker compose logs -f

https://saas-taysirflow.duckdns.org/

------------------------------------------------------------------------------------------------------------

3. Planifier chaque nuit à 2h
crontab -e
0 2 * * * /mnt/data/n2f/backup.sh >> /mnt/data/backups/backup.log 2>&1



---------------------------------------FIN Installation---------------------------------------------------------------------

importer les roles dans gestion des appllications

https://taysirflow.duckdns.org/#/ds/admin.root.templating.template/edit/3
Dans le champ "Valeur Expr." de cette fenêtre, remplacez tout le texte par ceci :
eval: com.axelor.utils.helpers.StringHelper.escapeHtml(transientPassword)
eval: com.axelor.utils.helpers.StringHelper.escapeHtml(__repo__(User).find(id).transientPassword)

 
ajouter le role Expense User et role mobile base et mobile hr    a la group HRM
retirer le role role.mobile.hr de group !!! securiter
et perm.mobile.MetaFile.r en Cochez la case Modification (Write).
com.axelor.meta.db.MetaTheme
il faut bien setter les colonne dasn     com.axelor.apps.hr.db.HRConfig impression expense NF
//et Timesheet Read:
//ajpter la permission perm.base.Product.rwcde au role Expense User
//aussi perm.auth.my,perm.base.company.r


------------pas avec nginix on a utiliser caddy:2-------------------

-------------------
1. Créer les deux domaines sur duckdns.org

Votre compte est à 1/5, il reste de la place. Dans la case « sub domain » puis « add domain », créez :

saas-taysirflow
api-taysirflow
---------------
sudo ln -s /etc/nginx/sites-available/saas /etc/nginx/sites-enabled/saas
sudo nginx -t && sudo systemctl reload nginx
sudo certbot --nginx -d saas-taysirflow.duckdns.org -d api-taysirflow.duckdns.org --redirect
--------------------------------------------------------------------------
4. Ouvrir les ports chez Infomaniak

Dans le pare-feu du panneau Infomaniak, autorisez TCP 80 et 443 en entrée. Sans cela, Let’s Encrypt ne peut pas valider le domaine. Si ufw est actif : sudo ufw allow 80,443/tcp.
5. Obtenir le certificat HTTPS
sudo certbot --nginx -d taysirflow.duckdns.org --redirect
softstream2027@gmail.com
6. Vérifier Depuis votre PC :
curl -I https://taysirflow.duckdns.org

2. Vérifier le renouvellement automatique du certificat
sudo certbot renew --dry-run
systemctl list-timers | grep certbot
3. Sécuriser Axelor

Changez le mot de passe admin (et ceux des comptes par défaut) dès maintenant.
Si des liens ou redirections partent en http://, réglez application.base.url=https://taysirflow.duckdns.org.

4. Sécurité générale

Régénérez le token DuckDNS, visible sur votre capture d’écran.
Limitez SSH (port 22) à votre IP dans le pare-feu Infomaniak si possible.
Gardez ouverts uniquement 22, 80 et 443.


2. Vérifier le renouvellement automatique du certificat
sudo certbot renew --dry-run
systemctl list-timers | grep certbot

5. Robustesse après redémarrage

Vérifiez que /mnt/data est monté automatiquement (/etc/fstab), car Docker et containerd y sont maintenant.
Vérifiez que les services démarrent au boot : 
systemctl is-enabled docker containerd nginx
Vos conteneurs doivent avoir restart: unless-stopped dans le compose.
6. Sauvegardes de la base
docker exec n2f-db pg_dump -U <user> <db> | gzip > /mnt/data/backup-$(date +%F).sql.gz
Vous pouvez la planifier avec crontab -e, par exemple chaque nuit à 2h. Pensez aussi à copier ces sauvegardes hors du serveur.

cd /mnt/data/n2f
mkdir -p /mnt/data/backups
cat > backup.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
umask 077

COMPOSE_DIR=/mnt/data/n2f
BACKUP_DIR=/mnt/data/backups
RETENTION_DAYS=7
STAMP=$(date +%F_%H%M)

DB_USER=$(grep '^DB_USER=' "$COMPOSE_DIR/.env" | cut -d= -f2-)
DB_NAME=$(grep '^DB_NAME=' "$COMPOSE_DIR/.env" | cut -d= -f2-)

mkdir -p "$BACKUP_DIR"
echo "[$(date '+%F %T')] Début de la sauvegarde"

# 1. Base de données (format custom, compressé, restaurable avec pg_restore)
DB_FILE="$BACKUP_DIR/db_${DB_NAME}_${STAMP}.dump"
docker exec n2f-db pg_dump -U "$DB_USER" -d "$DB_NAME" -Fc > "$DB_FILE.tmp"

# Vérification : le dump doit être lisible
docker exec -i n2f-db pg_restore -l < "$DB_FILE.tmp" > /dev/null
mv "$DB_FILE.tmp" "$DB_FILE"

# 2. Fichiers Axelor (pièces jointes, etc.)
FILES_FILE="$BACKUP_DIR/files_${STAMP}.tar.gz"
tar czf "$FILES_FILE.tmp" -C /mnt/data axelor-data
mv "$FILES_FILE.tmp" "$FILES_FILE"

# 3. Rotation
find "$BACKUP_DIR" -type f \( -name 'db_*.dump' -o -name 'files_*.tar.gz' \) -mtime +"$RETENTION_DAYS" -delete

echo "[$(date '+%F %T')] OK : $(basename "$DB_FILE") ($(du -h "$DB_FILE" | cut -f1)), $(basename "$FILES_FILE") ($(du -h "$FILES_FILE" | cut -f1))"
EOF
chmod 700 backup.sh
2. Tester une fois à la main
./backup.sh
ls -lh /mnt/data/backups
3. Planifier chaque nuit à 2h
crontab -e
0 2 * * * /mnt/data/n2f/backup.sh >> /mnt/data/backups/backup.log 2>&1
--------------------------------------
Restauration
cd /mnt/data/n2f
docker compose stop app
docker exec -i n2f-db pg_restore -U sbsoft2026 -d sbsoft2026 --clean --if-exists --no-owner < /mnt/data/backups/db_sbsoft2026_2026-11-09_0938.dump
docker compose start app
Pour les fichiers :
sudo tar xzf /mnt/data/backups/files_2026-11-09_0938.tar.gz -C /mnt/data

1. Corriger les variables dans GitLab
https://gitlab.com/k8s-axelor/softstream-saas/-/settings/ci_cd#js-cicd-variables-settings
NEXT_PUBLIC_API_URL=https://api-taysirflow.duckdns.org et non pas https://softstream.taysirflow.duckdns.org
et alors modifier le url webhooks dans stripe:
1. Corriger l’URL dans Stripe Cliquez sur Modifier la destination et remplacez l’URL par :
https://api-taysirflow.duckdns.org/api/webhooks/stripe
------------------------------------------------------

Utilisez-la dans votre Helm values.yaml : 
image:
  repository: n2f
  tag: v1.0.0
  pullPolicy: IfNotPresent


------------pas avec nginix on a utiliser caddy:2-------------------
https nginix :
2. Installer Nginx et Certbot
sudo apt install -y nginx certbot python3-certbot-nginx

sudo nano /etc/nginx/sites-available/n2f
server {
    listen 80;
    server_name taysirflow.duckdns.org;

    client_max_body_size 100m;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        # Timeout long pour Axelor (qui peut mettre du temps à générer des rapports)
        proxy_read_timeout 300s;
        proxy_connect_timeout 300s;
        proxy_send_timeout 300s;
    }
}
sudo nano /etc/nginx/sites-available/saas
# --- FRONTEND NEXT.JS ---
server {
    listen 80;
    server_name saas-taysirflow.duckdns.org;

    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        # 👇 CRUCIAL POUR NEXT.JS (WebSockets / Hot Reload)
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}

# --- BACKEND NESTJS (API) ---
server {
    listen 80;
    server_name api-taysirflow.duckdns.org;

    client_max_body_size 20m;

    location / {
        proxy_pass http://127.0.0.1:4000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        # 👇 CRUCIAL POUR NESTJS (WebSockets)
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
# Activer les sites
sudo ln -s /etc/nginx/sites-available/n2f /etc/nginx/sites-enabled/
sudo ln -s /etc/nginx/sites-available/saas /etc/nginx/sites-enabled/

# Supprimer le site par défaut (pour éviter les conflits)
sudo rm -f /etc/nginx/sites-enabled/default

# Tester la syntaxe
sudo nginx -t

# Recharger Nginx
sudo systemctl reload nginx

# Certificat pour Axelor
sudo certbot --nginx -d taysirflow.duckdns.org --redirect

softstream2027@gmail.com

# Certificat pour le SaaS (Front + API d'un coup)
sudo certbot --nginx -d saas-taysirflow.duckdns.org -d api-taysirflow.duckdns.org --redirect

/*
ou bien:
-------------------------en cas de souci-----------------------------
docker buildx build --build-arg AOS_VERSION=v8.4.8 -t n2f:v1.0.0 --load .
Règle d'or : N'utilisez jamais --force-recreate pour le service app sur une base de données  docker compose up -d --force-recreate app
docker compose up -d app
docker exec n2f-app /home/axelor/tomcat/bin/version.sh | head -3
------------------------------------------------------

3. Créer la configuration du site
sudo tee /etc/nginx/sites-available/n2f >/dev/null <<'EOF'
server {
    listen 80;
    server_name taysirflow.duckdns.org;

    client_max_body_size 100m;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_read_timeout 300s;
    }
}
EOF

sudo ln -s /etc/nginx/sites-available/n2f /etc/nginx/sites-enabled/n2f
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl reload nginx
---------------------------------------------------------------------------
sudo tee /etc/nginx/sites-available/saas >/dev/null <<'EOF'
server {
    listen 80;
    server_name saas-taysirflow.duckdns.org;
    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
server {
    listen 80;
    server_name api-taysirflow.duckdns.org;
    client_max_body_size 20m;
    location / {
        proxy_pass http://127.0.0.1:4000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOF
------
*/



 
------------a zero----------------------------

Copies de sécurité :
  copie de sécurité de l'état actuel : /mnt/data/backups/pre-restore_axelor_2026-11-12_205808.dump
  copie de sécurité de l'état actuel : /mnt/data/backups/pre-restore_saas_2026-11-12_205808.dump

./restore.sh list  
voir backupsDemo/
 ./restore.sh 2026-11-12_205808 all
 
 ---------------ègle d'or : N'utilisez jamais --force-recreate pour le service app--------------docker compose up -d --force-recreate app-----

 # 
 docker compose exec -T db psql -U sbsoft2026 -d sbsoft2026 -v ON_ERROR_STOP=1 < delete_all.sql
 modifier le pwd de admin
docker compose up -d --force-recreate app
  docker compose up -d app
# 1. Arrêter le conteneur de la base SaaS
docker compose stop saas-db
# 2. Vider le dossier de données (ATTENTION : cela supprime tout)
sudo rm -rf /mnt/data/saas-postgres-data/*
# 3. Redémarrer le conteneur (il va recréer une base vierge)
docker compose up -d saas-db
docker compose exec backend npx prisma migrate reset --force
docker compose exec backend npx prisma db push
docker compose restart backend


docker compose pull frontend
docker compose up -d --force-recreate frontend

docker compose pull backend
docker compose up -d --force-recreate backend

docker compose logs --tail=100 backend

docker compose up -d --force-recreate app
docker compose logs -f app

------------------------------
SoftStream
La création de votre espace n’a pas abouti

Votre paiement a bien été reçu, mais l’espace n’a pas pu être finalisé. Contactez le support en indiquant la référence ci-dessous : nous reprenons la création sans nouveau paiement.

Référence cmwfdocuy0000pj1vhpg4ynf1
->il faut dans ce cas envoyer un mail au support

2f-app  | Caused by: org.postgresql.util.PSQLException: ERROR: duplicate key value violates unique constraint "uk_kow9mvtxabxwu64owau9r4feu"
n2f-app  |   Detail: Key (code, company, type_select)=(FY2026, 2, 1) already exists

n2f-app  | 2026-11-13 20:37:24.369 ERROR 7 --- [nio-8080-exec-4] o.h.engine.jdbc.spi.SqlExceptionHelper   : ERROR: duplicate key value violates unique constraint "uk_kow9mvtxabxwu64owau9r4feu"
n2f-app  |   Detail: Key (code, company, type_select)=(FY2026, 2, 1) already exists.
n2f-app  | 2026-11-13 20:37:24.385 ERROR 7 --- [nio-8080-exec-4] c.a.a.b.s.exception.TraceBackService     : org.hibernate.exception.ConstraintViolationException: could not execute statement [ERROR: duplicate key value violates unique constraint "uk_kow9mvtxabxwu64owau9r4feu"
n2f-app  |   Detail: Key (code, company, type_select)=(FY2026, 2, 1) already exists.] [insert into base_year (archived,attrs,closure_date_time,code,company,created_by,created_on,from_date,import_id,import_origin,name,period_duration_select,process_instance_id,reported_balance_date,status_select,to_date,type_select,updated_by,updated_on,version,id) values (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)]






















#Axelor std v8.4.8:
https://github.com/axelor/axelor-docker.git
https://github.com/axelor/open-suite-webapp/tree/v8.4.8
https://github.com/softstream2027

#Activer l'envoi des e-mails du stream=true
com.axelor.studio.db.AppBase.activateStreamEmailSending

 
------------------


  /*
# Build v8.4.8 version
#docker build   --build-arg AOS_VERSION=v8.4.8   -t axelor/aos-ce:v8.4.8 .
#docker build --build-arg AOS_VERSION=v8.4.8 -t n2f:v1.0.0 .
ou bien
docker build --no-cache \
  --build-arg AOS_VERSION=v8.4.8 \
  -t n2f:v1.0.0 .
  # docker buildx build --no-cache --build-arg AOS_VERSION=v8.4.8 -t n2f:v1.0.0 --load .
*/



(echo '"key","message","comment","context"'; \
docker compose exec -T db psql -U sbsoft2026 -d sbsoft2026 -c "
COPY (
  SELECT t.message_key AS k, t.message_value AS m, NULL::text AS c, NULL::text AS x
  FROM meta_translation t
  WHERE t.language = 'fr'
  ORDER BY t.message_key
) TO STDOUT WITH (FORMAT csv, FORCE_QUOTE (k, m))
") > messages_de.csv


scp -i ~/.ssh/mekkaoui.pem  ubuntu@83.228.244.59:/mnt/data/n2f/messages_de.csv /home/audaxis/Documents/axelor/Chaima/n2f-custo/src/main/resources/i18n





--
keytool -genkeypair -v   -keystore n2f-release.keystore   -alias n2f   -keyalg RSA -keysize 2048 -validity 10000
Entrez le mot de passe du fichier de clés :!!!Chaima!!!2027!!!
Ressaisissez le nouveau mot de passe : 
Quels sont vos nom et prénom ?
  [Unknown]:  Chaima Mekkaoui
Quel est le nom de votre unité organisationnelle ?
  [Unknown]:  N2F
Quel est le nom de votre entreprise ?
  [Unknown]:  N2F
Quel est le nom de votre ville de résidence ?
  [Unknown]:  
Quel est le nom de votre état ou province ?
  [Unknown]:  
Quel est le code pays à deux lettres pour cette unité ?
  [Unknown]:  
Est-ce CN=Chaima Mekkaoui, OU=N2F, O=N2F, L=Unknown, ST=Unknown, C=Unknown ?
  [non]:  non
Quels sont vos nom et prénom ?
  [Chaima Mekkaoui]:  
Quel est le nom de votre unité organisationnelle ?
  [N2F]:  
Quel est le nom de votre entreprise ?
  [N2F]:  
Quel est le nom de votre ville de résidence ?
  [Unknown]:  Suisse
Quel est le nom de votre état ou province ?
  [Unknown]:  
Quel est le code pays à deux lettres pour cette unité ?
  [Unknown]:  CH
Est-ce CN=Chaima Mekkaoui, OU=N2F, O=N2F, L=Suisse, ST=Unknown, C=CH ?
  [non]:  oui

Génération d'une paire de clés RSA de 2 048 bits et d'un certificat auto-signé (SHA256withRSA) d'une validité de 10 000 jours
        pour : CN=Chaima Mekkaoui, OU=N2F, O=N2F, L=Suisse, ST=Unknown, C=CH
[Stockage de n2f-release.keystore]


mkdir -p /home/audaxis/Documents/axelor/Chaima/secrets && cp n2f-release.keystore /home/audaxis/Documents/axelor/Chaima/secrets



N2f2026@outlook.fR
Mdp 987654321

