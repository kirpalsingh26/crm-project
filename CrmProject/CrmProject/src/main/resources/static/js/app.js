window.CRM = window.CRM || {};

CRM.app = (function () {
  function initDropdowns() {
    document.querySelectorAll("[data-dropdown]").forEach((root) => {
      const trigger = root.querySelector("[data-dropdown-trigger]");
      trigger &&
        trigger.addEventListener("click", (e) => {
          e.stopPropagation();
          document.querySelectorAll(".dropdown.is-open").forEach((d) => {
            if (d !== root) d.classList.remove("is-open");
          });
          root.classList.toggle("is-open");
        });
    });
    document.addEventListener("click", () => {
      document.querySelectorAll(".dropdown.is-open").forEach((d) => d.classList.remove("is-open"));
    });
  }

  function initPasswordToggles() {
    document.querySelectorAll("[data-password-toggle]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const input = document.querySelector(btn.getAttribute("data-password-toggle"));
        if (!input) return;
        input.type = input.type === "password" ? "text" : "password";
      });
    });
  }

  function init() {
    CRM.theme && CRM.theme.init();
    CRM.sidebar && CRM.sidebar.init();
    CRM.modal && CRM.modal.init();
    CRM.toast && CRM.toast.initFromServer();
    CRM.search && CRM.search.init();
    CRM.settings && CRM.settings.init();
    initDropdowns();
    initPasswordToggles();
  }

  document.addEventListener("DOMContentLoaded", init);

  return { init };
})();
