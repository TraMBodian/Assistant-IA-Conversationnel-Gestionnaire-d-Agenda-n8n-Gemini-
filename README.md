# 🤖 Assistant IA Conversationnel & Gestionnaire d'Agenda (n8n + Gemini)

Un assistant personnel autonome propulsé par **Google Gemini** et orchestré via **n8n**, permettant de gérer un agenda **Google Calendar** en langage naturel directement depuis **Telegram**, avec mémoire conversationnelle et journalisation persistante sous **PostgreSQL**.

---

## 🏗️ Architecture du Workflow

Le système repose sur une architecture conteneurisée multi-services (**Docker**) et un agent IA capable d'exécuter des actions (*Function Calling*) :

1. **Déclencheur (Telegram Trigger) :** Écoute en temps réel les messages entrants de l'utilisateur via webhook.
2. **Cerveau IA (AI Agent + Google Gemini Chat Model) :** Analyse l'intention de l'utilisateur et décide d'appeler les outils appropriés ou de répondre directement.
3. **Mémoire Contextuelle (Postgres Chat Memory) :** Conserve l'historique des échanges dans PostgreSQL pour maintenir le contexte de la conversation.
4. **Outils Google Calendar (Function Calling) :**
   * `Créer un rendez-vous` (`create: event`) : Planifie un événement avec date, heure et description.
   * `Lister les rendez-vous` (`getAll: event`) : Consulte les disponibilités et les événements à venir.
   * `Supprimer un rendez-vous` (`delete: event`) : Annule un événement existant.
5. **Réponse & Traçabilité :** Envoie la confirmation sur Telegram (`Send a text message`) et enregistre les métadonnées d'exécution dans une table dédiée (`Insert rows in a table` sur PostgreSQL).

---

## 🛠️ Stack Technique

* **Orchestration & Automatisation :** [n8n](https://n8n.io/) (Self-hosted)
* **Modèle de Langage (LLM) :** Google Gemini API
* **Base de Données & Mémoire IA :** PostgreSQL
* **Intégrations API :** Telegram Bot API, Google Calendar API
* **Infrastructure :** Docker & Docker Compose, ngrok (exposition sécurisée des webhooks en local)

---

## 📂 Structure du Projet

```text
├── sql/
│   └── init.sql                                 # Script d'initialisation des tables PostgreSQL
├── workflows/
│   └── telegram-gemini-calendar-agent.json      # Export du workflow n8n complet
├── .env.example                                 # Modèle des variables d'environnement
├── .gitignore                                   # Exclusion des fichiers sensibles et sauvegardes
├── docker-compose.yml                           # Configuration des conteneurs n8n & PostgreSQL
└── README.md                                    # Documentation du projet

```

---

## 🚀 Installation et Déploiement

### 1. Prérequis

* [Docker](https://www.docker.com/) et Docker Compose installés.
* Un token de bot Telegram (via [@BotFather](https://t.me/BotFather)).
* Une clé API **Google Gemini** (via Google AI Studio).
* Un projet Google Cloud avec l'**API Google Calendar** activée (identifiants OAuth2).
* Un tunnel HTTPS (ex. `ngrok`) si hébergé en local pour recevoir les webhooks Telegram.

### 2. Cloner le dépôt et configurer l'environnement

```bash
git clone [https://github.com/TON-PROFIL/n8n-ai-calendar-assistant.git](https://github.com/TON-PROFIL/n8n-ai-calendar-assistant.git)
cd n8n-ai-calendar-assistant

# Copier le fichier d'exemple et renseigner vos identifiants
cp .env.example .env

```

### 3. Démarrer les services avec Docker

```bash
docker-compose up -d

```

* L'interface n8n sera accessible sur `http://localhost:5678`.
* La base de données PostgreSQL exécutera automatiquement le script `sql/init.sql` au premier démarrage.

### 4. Importer le workflow dans n8n

1. Ouvrez l'interface web de **n8n**.
2. Créez un nouveau workflow, cliquez sur **`...`** (en haut à droite) > **Import from File**.
3. Sélectionnez `workflows/telegram-gemini-calendar-agent.json`.
4. Configurez vos **Credentials** dans les nœuds respectifs :
* **Telegram API** (Bot Token)
* **Google Gemini (PaLM) API** (API Key)
* **Google Calendar OAuth2 API**
* **Postgres** (Hôte, base de données, utilisateur et mot de passe définis dans `.env`)


5. Activez le workflow (**Publish**).

---

## 💬 Exemples d'utilisation sur Telegram

* *"Quels sont mes rendez-vous prévus demain ?"*
* *"Planifie une réunion d'équipe vendredi prochain de 10h à 11h30."*
* *"Annule mon rendez-vous de vendredi matin."*

