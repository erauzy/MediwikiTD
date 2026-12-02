#!/bin/bash
set -e

# Repart de zéro à chaque lancement (évite les restes d'un essai raté)
docker compose down -v
docker compose up -d --wait

echo "Installation de MediaWiki..."
docker compose exec -T mediawiki php maintenance/run.php install \
  --dbtype mysql --dbserver database --dbname my_wiki \
  --dbuser wikiuser --dbpass example \
  --server "https://${CODESPACE_NAME}-8080.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}" \
  --scriptpath "" \
  --pass 'MotDePasseAdmin123!' \
  MonWiki Admin

echo "Ajout du logo..."
docker compose cp mediawiki_config/images/Logo.png mediawiki:/var/www/html/images/Logo.png
docker compose exec -T mediawiki bash -c 'cat >> /var/www/html/LocalSettings.php <<EOF

# Logo personnalisé
\$wgLogos = [ "1x" => "/images/Logo.png" ];
EOF'


echo ""
echo "Terminé ! Onglet « Ports » > port 8080 > cliquer sur l'icône globe."
echo "Connexion : Admin / MotDePasseAdmin123!"
