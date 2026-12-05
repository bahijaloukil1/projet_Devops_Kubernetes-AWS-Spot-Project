import json
import os
import threading
from pathlib import Path

from flask import Flask, jsonify, request, send_from_directory

BASE_DIR = Path(__file__).resolve().parent
DATA_FILE = Path(os.environ.get("DATA_FILE", BASE_DIR / "data" / "tasks.json"))
DATA_FILE.parent.mkdir(parents=True, exist_ok=True)

app = Flask(__name__, static_folder="static", static_url_path="/static")
lock = threading.Lock()


def load_tasks():
    if not DATA_FILE.exists():
        return []
    try:
        return json.loads(DATA_FILE.read_text(encoding="utf-8"))
    except json.JSONDecodeError:
        return []


def save_tasks(tasks):
    DATA_FILE.write_text(json.dumps(tasks, ensure_ascii=False, indent=2), encoding="utf-8")


def next_id(tasks):
    return max((t["id"] for t in tasks), default=0) + 1


# ---------- Frontend ----------
@app.get("/")
def index():
    return send_from_directory("static", "index.html")


# ---------- API REST ----------
@app.get("/api/health")
def health():
    return jsonify(status="ok")


@app.get("/api/tasks")
def list_tasks():
    with lock:
        return jsonify(load_tasks())


@app.get("/api/tasks/<int:task_id>")
def get_task(task_id):
    with lock:
        for t in load_tasks():
            if t["id"] == task_id:
                return jsonify(t)
    return jsonify(error="Tâche introuvable"), 404


@app.post("/api/tasks")
def create_task():
    data = request.get_json(silent=True) or {}
    title = (data.get("title") or "").strip()
    if not title:
        return jsonify(error="Le champ 'title' est obligatoire"), 400
    with lock:
        tasks = load_tasks()
        task = {"id": next_id(tasks), "title": title, "done": False}
        tasks.append(task)
        save_tasks(tasks)
    return jsonify(task), 201


@app.put("/api/tasks/<int:task_id>")
def update_task(task_id):
    data = request.get_json(silent=True) or {}
    with lock:
        tasks = load_tasks()
        for t in tasks:
            if t["id"] == task_id:
                if "title" in data:
                    title = (data["title"] or "").strip()
                    if not title:
                        return jsonify(error="Le titre ne peut pas être vide"), 400
                    t["title"] = title
                if "done" in data:
                    t["done"] = bool(data["done"])
                save_tasks(tasks)
                return jsonify(t)
    return jsonify(error="Tâche introuvable"), 404


@app.delete("/api/tasks/<int:task_id>")
def delete_task(task_id):
    with lock:
        tasks = load_tasks()
        new_tasks = [t for t in tasks if t["id"] != task_id]
        if len(new_tasks) == len(tasks):
            return jsonify(error="Tâche introuvable"), 404
        save_tasks(new_tasks)
    return "", 204


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port, debug=os.environ.get("FLASK_DEBUG") == "1")
