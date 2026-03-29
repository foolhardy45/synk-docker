# SYNK - Infrastructure & Démarrage Rapide

Ce dépôt contient uniquement la configuration Docker. Pour lancer le projet, vous devez assembler les morceaux (API + Front) en suivant ce guide étape par étape.

---

## 1. Pré-requis

Avant de commencer, vérifiez que vous avez installé :
* **Docker **.
* **Git**.

---

## 2. Installation (Copier-Coller)

Ouvrez votre terminal dans le dossier où vous avez cloné ce dépôt, et suivez les étapes.

### Étape A : Récupérer le code source
Le `docker-compose` attend des noms de dossiers précis. Nous allons cloner les projets et forcer leur nom.

**1. Cloner le Backend et le Frontend :**
*(Remplacez l'URL ci-dessous par les lien GitHub )*
```bash
git clone <LIEN_GITHUB_DE_L_API> BUT3_2026_SAES5_SYNK-API
git clone <LIEN_GITHUB_DU_FRONT> BUT3_2026_SAES5_SYNK-FRONT
```
### Étape B : Configuration des secrets
Vous devez créer le fichier de configuration `.env` à partir du modèle fourni (.env.template).
```bash
cp .env.template .env
```

Ensuite, ouvrez le fichier `.env` qui vient d'être créé et remplissez les valeurs manquantes (mots de passe, etc.) après le signe =.
```properties
POSTGRES_USER=postgres
POSTGRES_PASSWORD=root
POSTGRES_DB=synk
PORT_BDD=5432
PORT_BACK=8080
PORT_FRONT=80

MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=mon-email@gmail.com
MAIL_PASSWORD=mon-mot-de-passe-application
MAIL_SMTP_AUTH=true
MAIL_SMTP_STARTTLS_ENABLE=true
MAIL_SMTP_STARTTLS_REQUIRED=true
MAIL_SMTP_SSL_TRUST=*
```
## 3. Démarrage
Une fois les dossiers présents et le fichier `.env` rempli, lancez :
```bash
docker-compose up --build
```
## 4.Accéder à l'application
Une fois le démarrage terminé :

* Application Web : http://localhost:VOTRE_PORT_FRONT (ou le port choisi dans le .env)
* API Swagger : http://localhost:VOTRE_PORT_BACK/swagger-ui.html
* Base de données : localhost:VOTRE_PORT_BDD
---

## Contexte & contribution

Projet réalisé en équipe dans le cadre de la SAÉ S5 — BUT3 Informatique, IUT de Montreuil.

**Mon rôle :** Mise en place de la conteneurisation complète du projet (Dockerfiles, docker-compose, configuration des services).

### Repos liés

- [synk-front](https://github.com/tayrell/synk-front) — Frontend Angular
- [synk-api](https://github.com/tayrell/synk-api) — Backend Spring Boot




