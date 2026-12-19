window.CRM = window.CRM || {};

CRM.toast = (function () {
  function ensureStack() {
    let stack = document.querySelector(".toast-stack");
    if (!stack) {
      stack = document.createElement("div");
      stack.className = "toast-stack";
      document.body.appendChild(stack);
    }
    return stack;
  }

  function show(message, type = "info", title) {
    const stack = ensureStack();
    const el = document.createElement("div");
    el.className = `toast toast-${type}`;
    el.innerHTML = `
      <div>
        <div class="toast__title">${title || type.charAt(0).toUpperCase() + type.slice(1)}</div>
        <div class="toast__msg">${message}</div>
      </div>`;
    stack.appendChild(el);
    setTimeout(() => {
      el.classList.add("is-leaving");
      setTimeout(() => el.remove(), 180);
    }, 3200);
  }

  function initFromServer() {
    document.querySelectorAll("[data-server-toast]").forEach((node) => {
      show(node.dataset.message || node.textContent.trim(), node.dataset.type || "info", node.dataset.title);
      node.remove();
    });
  }

  return { show, initFromServer };
})();
