const get_ingridience = async () => {
  const response = await fetch("/api/ingr");

  if (!response.ok) {
    throw new Error(`Bad HTTP: ${response.status}`);
  }

  return await response.json();
};

const render_side = async () => {
  const sidebar = document.getElementById("sidebar");
  if (!sidebar) return;

  sidebar.innerHTML = "<p>Loading ingredients...</p>";

  try {
    const ingredients = await get_ingridience();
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

      const name_el = document.createElement("strong");
      name_el.textContent = item.name;

      const desc_el = document.createElement("small");
      desc_el.textContent = item.description ?? "";

      card.append(name_el, desc_el);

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
  });
};

document.addEventListener("DOMContentLoaded", () => {
  render_side();
  setupGridDrop();
});
