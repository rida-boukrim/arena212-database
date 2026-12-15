# Arena 212 — MySQL avec Docker

Ce projet permet de mettre en place un environnement de base de données MySQL avec Docker Compose et de l'administrer via phpMyAdmin, sans installer MySQL directement sur la machine.

## Prérequis

- Docker installé et démarré (Docker Desktop ou Docker Engine).
- Docker Compose v2.

```bash
docker --version
docker compose version
```

## Structure du projet

```text
arena212/
├── compose.yaml
├── .env.example
├── .env             # Configuration locale (non versionnée)
├── .gitignore
└── README.md
```

## 1. Configurer l'environnement

Ouvrir un terminal à la racine du projet et copier `.env.example` vers `.env` :

```bash
cp .env.example .env
```

Sous PowerShell :

```powershell
Copy-Item .env.example .env
```

Renseigner les variables dans `.env` :

```dotenv
MYSQL_ROOT_PASSWORD=your_password
MYSQL_DATABASE=arena212_db
MYSQL_PORT=3306
PHPMYADMIN_PORT=8080
```

Remplacer `your_password` par un mot de passe local. Ne pas partager ni versionner le fichier `.env`.

## 2. Démarrer les services

```bash
docker compose up -d
```

Vérifier leur état :

```bash
docker compose ps
docker compose logs mysql
```

Attendre que MySQL soit prêt avant de se connecter.

| Service | Image | Port hôte par défaut | Port interne |
| --- | --- | --- | --- |
| MySQL | `mysql:8.0` | 3306 | 3306 |
| phpMyAdmin | `phpmyadmin:latest` | 8080 | 80 |

## 3. Se connecter à MySQL

### En ligne de commande

```bash
docker compose exec mysql mysql -u root -p
```

Saisir le mot de passe défini dans `.env`, puis exécuter :

```sql
SHOW DATABASES;
USE arena212_db;
SHOW TABLES;
```

Pour quitter le client MySQL :

```sql
EXIT;
```

### Via phpMyAdmin

Ouvrir [http://localhost:8080](http://localhost:8080) dans le navigateur (adapter le port si nécessaire).

- Utilisateur : `root`
- Mot de passe : valeur de `MYSQL_ROOT_PASSWORD` dans `.env`
- Base de données : `arena212_db`

## 4. Comprendre la configuration Docker

- **Image** : modèle utilisé pour créer un conteneur.
- **Conteneur** : instance d'une image.
- **Ports** : permettent d'accéder aux services depuis la machine hôte. La syntaxe est `IP:PORT_HOTE:PORT_CONTENEUR`.
- **Volume** : `mysql_data` conserve les données MySQL dans `/var/lib/mysql`, même après la suppression des conteneurs.
- **Réseau** : Docker Compose crée un réseau par défaut. phpMyAdmin communique avec MySQL via le nom du service `mysql`.
- **Variables d'environnement** : permettent de personnaliser la configuration sans inscrire les identifiants directement dans `compose.yaml`.

## 5. Commandes utiles

| Commande | Description |
| --- | --- |
| `docker compose up -d` | Créer et démarrer les services en arrière-plan |
| `docker compose ps` | Afficher l'état des services |
| `docker compose logs -f mysql` | Suivre les logs MySQL |
| `docker compose stop` | Arrêter les services |
| `docker compose start` | Redémarrer les services arrêtés |
| `docker compose down` | Supprimer les conteneurs et le réseau par défaut, en conservant le volume nommé |
| `docker volume ls` | Lister les volumes |
| `docker network ls` | Lister les réseaux |

## 6. Résolution des problèmes


**Port déjà utilisé :** modifier `MYSQL_PORT` ou `PHPMYADMIN_PORT` dans `.env`, puis relancer `docker compose up -d`.

**Connexion refusée :** vérifier les logs et attendre la fin de l'initialisation de MySQL.

**Ancien nom de base ou ancien mot de passe :** les variables d'initialisation MySQL ne s'appliquent que lorsque le répertoire de données est vide. Modifier `.env` ne modifie pas automatiquement une base déjà initialisée.

Pour réinitialiser entièrement un environnement de test :

```bash
docker compose down -v
docker compose up -d
```

> **Attention :** `docker compose down -v` supprime le volume nommé et toutes les données MySQL qu'il contient. Ne pas utiliser cette commande si les données doivent être conservées.

## Documentation

- [Docker Compose](https://docs.docker.com/compose/)
- [Image officielle MySQL](https://hub.docker.com/_/mysql)
- [Image officielle phpMyAdmin](https://hub.docker.com/_/phpmyadmin)

Cet environnement est destiné au développement local et à l'apprentissage, pas à un déploiement en production.
