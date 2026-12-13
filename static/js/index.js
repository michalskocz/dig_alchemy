const gridState = {};

const getIngredients = async () => {
  const response = await fetch("/api/ingr");

  if (!response.ok) {
    throw new Error(`Bad HTTP: ${response.status}`);
  }

  return await response.json();
};

const renderSidebar = async () => {
  const sidebar = document.getElementById("sidebar");
  if (!sidebar) return;

  sidebar.innerHTML = "<p>Loading ingredients...</p>";

  try {
    const ingredients = await getIngredients();
    sidebar.innerHTML = "";

    if (!Array.isArray(ingredients) || ingredients.length === 0) {
      sidebar.innerHTML = "<p>No ingredients found.</p>";
      return;
    }

    const fragment = document.createDocumentFragment();

    ingredients.forEach((item) => {
      const card = document.createElement("div");
      card.className = "ingridience-item";
      card.draggable = true;
      card.dataset.id = item.id;
      card.title = item.description ?? "";

      const nameEl = document.createElement("strong");
      nameEl.textContent = item.name;

      const descEl = document.createElement("small");
      descEl.textContent = item.description ?? "";

      card.append(nameEl, descEl);

      card.addEventListener("dragstart", (e) => {
        e.dataTransfer.setData(
          "application/json",
          JSON.stringify({
            id: item.id,
            name: item.name,
          })
        );
        card.classList.add("dragging");
      });

      card.addEventListener("dragend", () => {
        card.classList.remove("dragging");
      });

      fragment.appendChild(card);
    });

    sidebar.appendChild(fragment);
  } catch (e) {
    console.error("Failed to render ingredients:", e);
    sidebar.innerHTML = `<p>Failed to load ingredients: ${e.message}</p>`;
  }
};

const setupGridDrop = () => {
  const slots = document.querySelectorAll(".main-grid .element");

  slots.forEach((slot) => {
    slot.addEventListener("dragover", (e) => {
      e.preventDefault();
      slot.classList.add("drag-over");
    });

    slot.addEventListener("dragleave", () => {
      slot.classList.remove("drag-over");
    });

    slot.addEventListener("drop", (e) => {
      e.preventDefault();
      slot.classList.remove("drag-over");

      const raw = e.dataTransfer.getData("application/json");
      if (!raw) return;

      const ingredient = JSON.parse(raw);
      slot.textContent = ingredient.name;
      slot.dataset.ingredientId = ingredient.id;
      gridState[slot.id] = ingredient.id;
    });

    slot.addEventListener("click", () => {
      slot.textContent = "";
      delete slot.dataset.ingredientId;
      delete gridState[slot.id];
    });
  });
};

const clearGrid = () => {
  const slots = document.querySelectorAll(".main-grid .element");
  slots.forEach((slot) => {
    slot.textContent = "";
    delete slot.dataset.ingredientId;
  });
  Object.keys(gridState).forEach((key) => delete gridState[key]);
};

const setupSubmit = () => {
  const submitBtn = document.getElementById("submit-btn");
  const clearBtn = document.getElementById("clear-btn");
  const resultBox = document.getElementById("result");

  if (clearBtn) {
    clearBtn.addEventListener("click", () => {
      clearGrid();
      if (resultBox) resultBox.innerHTML = "";
    });
  }

  if (!submitBtn) return;

  submitBtn.addEventListener("click", async () => {
    const ids = Object.values(gridState).filter((id) => id !== undefined && id !== null);

    if (ids.length === 0) {
      if (resultBox) resultBox.textContent = "Select at least one ingredient.";
      return;
    }

    const idsParam = ids.join(";");

    try {
      const response = await fetch(`/api/recepe/${encodeURIComponent(idsParam)}`);

      if (response.status === 404) {
        if (resultBox) resultBox.textContent = "Nothing was created from these ingredients.";
        return;
      }

      if (!response.ok) {
        throw new Error(`HTTP ${response.status}`);
      }

      const recipes = await response.json();
      if (resultBox) {
        if (Array.isArray(recipes) && recipes.length > 0) {
          resultBox.innerHTML = recipes
            .map((r) => `<strong>${r.title ?? ""}</strong>: ${r.description ?? ""}`)
            .join("<br>");
        } else {
          resultBox.textContent = "No matching recipe found.";
        }
      }
    } catch (e) {
      console.error("Failed to validate recipe:", e);
      if (resultBox) resultBox.textContent = `Connection error: ${e.message}`;
    }
  });
};

document.addEventListener("DOMContentLoaded", () => {
  renderSidebar();
  setupGridDrop();
  setupSubmit();
});
