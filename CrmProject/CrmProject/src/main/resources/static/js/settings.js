window.CRM = window.CRM || {};

CRM.settings = (function () {
  const KEYS = {
    notifyEnquiry: "crm-notify-enquiry",
    notifyFollowup: "crm-notify-followup",
    notifySale: "crm-notify-sale",
    compactSidebar: "crm-sidebar-collapsed",
    reduceMotion: "crm-reduce-motion"
  };

  const SECTIONS = ["profile", "appearance", "notifications", "workspace", "account"];

  function readBool(key, fallback) {
    const value = localStorage.getItem(key);
    if (value === null) return fallback;
    return value === "1" || value === "true";
  }

  function writeBool(key, value) {
    localStorage.setItem(key, value ? "1" : "0");
  }

  function applyReduceMotion(enabled) {
    document.documentElement.classList.toggle("reduce-motion", enabled);
  }

  function applyCompactSidebar(enabled) {
    const shell = document.querySelector(".app-shell");
    const sidebar = document.querySelector(".app-sidebar");
    if (!shell || !sidebar || window.innerWidth <= 1024) return;
    shell.classList.toggle("sidebar-collapsed", enabled);
    sidebar.classList.toggle("is-collapsed", enabled);
  }

  function syncThemeButtons(theme) {
    document.querySelectorAll("[data-theme-choice]").forEach((btn) => {
      btn.classList.toggle("is-active", btn.getAttribute("data-theme-choice") === theme);
    });
    const themeLabel = document.querySelector("[data-settings-theme-label]");
    if (themeLabel) {
      themeLabel.textContent = theme.charAt(0).toUpperCase() + theme.slice(1);
    }
  }

  function markSaved(message) {
    const pill = document.querySelector("[data-settings-save-pill]");
    if (pill) {
      pill.classList.add("is-saved");
      const text = pill.querySelector("[data-settings-save-text]");
      if (text) text.textContent = message || "Saved just now";
      clearTimeout(markSaved._timer);
      markSaved._timer = setTimeout(() => {
        if (text) text.textContent = "All changes saved";
      }, 2200);
    }
    updateSummary();
  }

  function updateToggleState(input) {
    const state = input.closest(".settings-row")?.querySelector("[data-toggle-state]");
    if (!state) return;
    state.textContent = input.checked ? "On" : "Off";
    state.classList.toggle("is-on", input.checked);
  }

  function updateSummary() {
    const alertsOn = [
      readBool(KEYS.notifyEnquiry, true),
      readBool(KEYS.notifyFollowup, true),
      readBool(KEYS.notifySale, false)
    ].filter(Boolean).length;

    const alertsEl = document.querySelector("[data-settings-alerts-count]");
    if (alertsEl) alertsEl.textContent = String(alertsOn);

    const motionEl = document.querySelector("[data-settings-motion-label]");
    if (motionEl) motionEl.textContent = readBool(KEYS.reduceMotion, false) ? "Reduced" : "Standard";

    const sidebarEl = document.querySelector("[data-settings-sidebar-label]");
    if (sidebarEl) sidebarEl.textContent = readBool(KEYS.compactSidebar, false) ? "Compact" : "Expanded";
  }

  function showSection(target) {
    const buttons = document.querySelectorAll("[data-settings-nav]");
    const panels = document.querySelectorAll("[data-settings-panel]");
    buttons.forEach((b) => b.classList.toggle("is-active", b.getAttribute("data-settings-nav") === target));
    panels.forEach((panel) => {
      panel.classList.toggle("is-active", panel.getAttribute("data-settings-panel") === target);
    });
    if (window.history && window.history.replaceState) {
      history.replaceState(null, "", "#" + target);
    } else {
      location.hash = target;
    }
    if (window.lucide) lucide.createIcons();
  }

  function initNav() {
    const buttons = document.querySelectorAll("[data-settings-nav]");
    if (!buttons.length) return;

    buttons.forEach((btn) => {
      btn.addEventListener("click", () => {
        showSection(btn.getAttribute("data-settings-nav"));
      });
    });

    const hash = (location.hash || "").replace("#", "");
    if (SECTIONS.includes(hash)) showSection(hash);
  }

  function initThemePicker() {
    document.querySelectorAll("[data-theme-choice]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const theme = btn.getAttribute("data-theme-choice");
        if (CRM.theme) CRM.theme.set(theme);
        syncThemeButtons(theme);
        markSaved("Theme updated");
        CRM.toast && CRM.toast.show("Theme preference saved.", "success", "Appearance updated");
      });
    });
    syncThemeButtons(CRM.theme ? CRM.theme.getPreference() : "light");
  }

  function bindToggle(selector, key, fallback, onChange) {
    const input = document.querySelector(selector);
    if (!input) return;
    const current = readBool(key, fallback);
    input.checked = current;
    updateToggleState(input);
    onChange && onChange(current);
    input.addEventListener("change", () => {
      writeBool(key, input.checked);
      updateToggleState(input);
      onChange && onChange(input.checked);
      markSaved("Preference saved");
      CRM.toast && CRM.toast.show("Your settings were updated.", "success", "Preference saved");
    });
  }

  function initReset() {
    const btn = document.querySelector("[data-settings-reset]");
    if (!btn) return;
    btn.addEventListener("click", () => {
      Object.values(KEYS).forEach((key) => localStorage.removeItem(key));
      localStorage.setItem("crm-theme", "light");
      if (CRM.theme) CRM.theme.set("light");
      syncThemeButtons("light");

      const defaults = {
        "#notifyEnquiry": true,
        "#notifyFollowup": true,
        "#notifySale": false,
        "#compactSidebar": false,
        "#reduceMotion": false
      };

      Object.entries(defaults).forEach(([selector, value]) => {
        const input = document.querySelector(selector);
        if (!input) return;
        input.checked = value;
        updateToggleState(input);
      });

      applyCompactSidebar(false);
      applyReduceMotion(false);
      markSaved("Defaults restored");
      CRM.toast && CRM.toast.show("Settings restored to defaults.", "success", "Reset complete");
      updateSummary();
    });
  }

  function init() {
    if (!document.querySelector("[data-settings-page]")) return;

    initNav();
    initThemePicker();
    initReset();

    bindToggle("#notifyEnquiry", KEYS.notifyEnquiry, true);
    bindToggle("#notifyFollowup", KEYS.notifyFollowup, true);
    bindToggle("#notifySale", KEYS.notifySale, false);
    bindToggle("#compactSidebar", KEYS.compactSidebar, false, applyCompactSidebar);
    bindToggle("#reduceMotion", KEYS.reduceMotion, false, applyReduceMotion);

    updateSummary();
    markSaved("All changes saved");
  }

  return { init };
})();
