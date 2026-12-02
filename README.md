# MediwikiTD
Si docker ne marche pas: codespace de github



## Lancement (Codespaces)

1. Ouvrir un Codespace sur ce dépôt.
2. Dans le terminal, lancer :

   ```bash
   chmod 755 setup.sh
   bash setup.sh
   ```

3. Attendre la fin de l'installation (1 à 2 minutes).
4. Onglet **Ports** → ligne du port **8080** → cliquer sur l'icône globe pour ouvrir le wiki.

**Connexion :** `Admin` / `MotDePasseAdmin123!`

## Attention

**Relancer `setup.sh` efface tout** (pages, comptes, modifications) et réinstalle un wiki vierge.
À ne lancer qu'une seule fois, ou en cas de problème.

Si vous fermez puis rouvrez votre Codespace, votre wiki est conservé : ne relancez pas le script.

## En cas de problème

- Vérifier l'état des conteneurs : `docker compose ps`
- Voir les erreurs : `docker compose logs mediawiki`
- En dernier recours : relancer `bash setup.sh` (repart de zéro).