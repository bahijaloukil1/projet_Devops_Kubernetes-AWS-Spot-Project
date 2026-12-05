# 📝 Todo App : Flask + HTML/CSS/JS + Docker

Application web simple :

- **Frontend** : HTML / CSS / JavaScript (dossier `static/`)
- **Backend** : Python Flask
- **API REST** : CRUD sur `/api/tasks`
- **Stockage** : fichier JSON (`data/tasks.json`)

## Structure

```
todo-app/
├── app.py               # Backend Flask + API REST
├── requirements.txt     # Dépendances Python
├── static/
│   ├── index.html       # Page principale
│   ├── style.css        # Styles
│   └── app.js           # Logique frontend (fetch vers l'API)
├── Dockerfile           # Image Docker
├── docker-compose.yml   # Lancement simplifié
├── .dockerignore
└── README.md
```

## Ce qu'il faut installer

| Pour lancer…        | Il faut installer                                              |
|---------------------|----------------------------------------------------------------|
| **Avec Docker**     | [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows / macOS) ou Docker Engine (Linux) |
| **Sans Docker**     | [Python 3.10+](https://www.python.org/downloads/) et `pip`     |

Rien d'autre : les dépendances Python (Flask, gunicorn) sont installées automatiquement.

---

## Option 1 : Lancer avec Docker (recommandé)

1. Décompresser le projet et ouvrir un terminal dans le dossier `todo-app`.
2. Construire l'image :
   ```bash
   docker build -t todo-app .
   ```
3. Lancer le conteneur :
   ```bash
   docker run -d --name todo-app -p 5000:5000 -v todo-data:/app/data todo-app
   ```
4. Ouvrir **http://localhost:5000** dans le navigateur.

### Ou avec Docker Compose (une seule commande)

```bash
docker compose up --build -d
```

### Commandes utiles

```bash
docker logs -f todo-app     # voir les logs
docker stop todo-app        # arrêter
docker start todo-app       # redémarrer
docker rm -f todo-app       # supprimer le conteneur
docker compose down         # arrêter (compose)
```

---

## Option 2 : Lancer sans Docker

```bash
# 1. Créer un environnement virtuel
python -m venv venv

# 2. L'activer
#    Windows :
venv\Scripts\activate
#    macOS / Linux :
source venv/bin/activate

# 3. Installer les dépendances
pip install -r requirements.txt

# 4. Lancer l'application
python app.py
```

Puis ouvrir **http://localhost:5000**.

---

## API REST

| Méthode  | URL                  | Description                | Corps JSON (exemple)          |
|----------|----------------------|----------------------------|-------------------------------|
| `GET`    | `/api/health`        | Vérifier que l'API répond  | n/a                           |
| `GET`    | `/api/tasks`         | Lister les tâches          | n/a                           |
| `GET`    | `/api/tasks/<id>`    | Récupérer une tâche        | n/a                           |
| `POST`   | `/api/tasks`         | Créer une tâche            | `{"title": "Acheter du pain"}`|
| `PUT`    | `/api/tasks/<id>`    | Modifier une tâche         | `{"done": true}`              |
| `DELETE` | `/api/tasks/<id>`    | Supprimer une tâche        | n/a                           |

### Tester avec curl

```bash
curl http://localhost:5000/api/tasks

curl -X POST http://localhost:5000/api/tasks \
     -H "Content-Type: application/json" \
     -d '{"title": "Ma première tâche"}'

curl -X PUT http://localhost:5000/api/tasks/1 \
     -H "Content-Type: application/json" \
     -d '{"done": true}'

curl -X DELETE http://localhost:5000/api/tasks/1
```

## Changer le port

- Docker : `docker run -p 8080:5000 ...` puis http://localhost:8080
- Sans Docker : `PORT=8080 python app.py` (Windows PowerShell : `$env:PORT=8080; python app.py`)

## Dépannage

- **Port 5000 déjà utilisé** (fréquent sur macOS) : utiliser un autre port, par ex. `-p 8080:5000`.
- **`docker: command not found`** : installer et démarrer Docker Desktop.
- **Les tâches disparaissent** : vérifier que le volume `-v todo-data:/app/data` est bien présent.
