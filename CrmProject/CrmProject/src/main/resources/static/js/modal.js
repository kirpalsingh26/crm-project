window.CRM = window.CRM || {};

CRM.modal = (function () {
  function open(id) {
    const el = document.getElementById(id);
    if (el) el.classList.add("is-open");
  }

  function close(id) {
    const el = document.getElementById(id);
    if (el) el.classList.remove("is-open");
  }

  function init() {
    document.querySelectorAll("[data-modal-open]").forEach((btn) => {
      btn.addEventListener("click", () => open(btn.getAttribute("data-modal-open")));
    });
    document.querySelectorAll("[data-modal-close]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const target = btn.getAttribute("data-modal-close");
        if (target) close(target);
        else btn.closest(".modal-backdrop")?.classList.remove("is-open");
      });
    });
    document.querySelectorAll(".modal-backdrop").forEach((backdrop) => {
      backdrop.addEventListener("click", (e) => {
        if (e.target === backdrop) backdrop.classList.remove("is-open");
      });
    });
  }

  return { init, open, close };
})();
