window.CRM = window.CRM || {};

CRM.theme = (function () {
  const KEY = "crm-theme";

  function resolve(preference) {
    if (preference === "system") {
      return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
    }
    return preference === "dark" ? "dark" : "light";
  }

  function getPreference() {
    return localStorage.getItem(KEY) || "light";
  }

  function get() {
    return document.documentElement.getAttribute("data-theme") || "light";
  }

  function set(preference) {
    const pref = preference === "system" || preference === "dark" ? preference : "light";
    localStorage.setItem(KEY, pref);
    document.documentElement.setAttribute("data-theme", resolve(pref));
    document.documentElement.setAttribute("data-theme-pref", pref);
    document.querySelectorAll("[data-theme-toggle]").forEach((btn) => {
      const next = resolve(pref) === "dark" ? "Switch to light mode" : "Switch to dark mode";
      btn.setAttribute("aria-label", next);
    });
  }

  function toggle() {
    const current = get();
    set(current === "dark" ? "light" : "dark");
  }

  function init() {
    set(getPreference());
    document.querySelectorAll("[data-theme-toggle]").forEach((btn) => {
      btn.addEventListener("click", toggle);
    });

    window.matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => {
      if (getPreference() === "system") set("system");
    });
  }

  return { init, toggle, get, set, getPreference };
})();
