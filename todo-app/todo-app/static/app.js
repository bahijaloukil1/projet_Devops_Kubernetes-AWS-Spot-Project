const API = "/api/tasks";

const form = document.getElementById("task-form");
const input = document.getElementById("task-input");
const list = document.getElementById("task-list");
const counter = document.getElementById("counter");
const message = document.getElementById("message");

function showError(text) {
  message.textContent = text;
  message.hidden = !text;
}

async function request(url, options = {}) {
  const res = await fetch(url, {
    headers: { "Content-Type": "application/json" },
    ...options,
  });
  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error(body.error || `Erreur ${res.status}`);
  }
  return res.status === 204 ? null : res.json();
}

function render(tasks) {
  list.innerHTML = "";
  tasks.forEach((task) => {
    const li = document.createElement("li");
    if (task.done) li.classList.add("done");

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.checked = task.done;
    checkbox.addEventListener("change", () => toggleTask(task));

    const span = document.createElement("span");
    span.textContent = task.title; // textContent: pas d'injection HTML

    const del = document.createElement("button");
    del.className = "delete";
    del.textContent = "✕";
    del.title = "Supprimer";
    del.addEventListener("click", () => deleteTask(task.id));

    li.append(checkbox, span, del);
    list.appendChild(li);
  });

  const remaining = tasks.filter((t) => !t.done).length;
  counter.textContent = tasks.length
    ? `${remaining} tâche(s) restante(s) sur ${tasks.length}`
    : "Aucune tâche pour le moment.";
}

async function loadTasks() {
  try {
    showError("");
    render(await request(API));
  } catch (e) {
    showError(e.message);
  }
}

async function toggleTask(task) {
  try {
    await request(`${API}/${task.id}`, {
      method: "PUT",
      body: JSON.stringify({ done: !task.done }),
    });
    loadTasks();
  } catch (e) {
    showError(e.message);
  }
}

async function deleteTask(id) {
  try {
    await request(`${API}/${id}`, { method: "DELETE" });
    loadTasks();
  } catch (e) {
    showError(e.message);
  }
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  const title = input.value.trim();
  if (!title) return;
  try {
    await request(API, { method: "POST", body: JSON.stringify({ title }) });
    input.value = "";
    loadTasks();
  } catch (e) {
    showError(e.message);
  }
});

loadTasks();
