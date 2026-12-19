window.CRM = window.CRM || {};

CRM.sidebar = (function () {
  function init() {
    const shell = document.querySelector(".app-shell");
    const sidebar = document.querySelector(".app-sidebar");
    const overlay = document.querySelector(".sidebar-overlay");
    const collapseBtn = document.querySelector("[data-sidebar-collapse]");
    const openBtns = document.querySelectorAll("[data-sidebar-open]");
    const closeBtns = document.querySelectorAll("[data-sidebar-close]");

    if (!shell || !sidebar) return;

    const collapsed = localStorage.getItem("crm-sidebar-collapsed") === "1";
    if (collapsed && window.innerWidth > 1024) {
      shell.classList.add("sidebar-collapsed");
      sidebar.classList.add("is-collapsed");
    }

    collapseBtn && collapseBtn.addEventListener("click", () => {
      shell.classList.toggle("sidebar-collapsed");
      sidebar.classList.toggle("is-collapsed");
      localStorage.setItem(
        "crm-sidebar-collapsed",
        sidebar.classList.contains("is-collapsed") ? "1" : "0"
      );
    });

    function open() {
      sidebar.classList.add("is-open");
      overlay && overlay.classList.add("is-visible");
    }

    function close() {
      sidebar.classList.remove("is-open");
      overlay && overlay.classList.remove("is-visible");
    }

    openBtns.forEach((b) => b.addEventListener("click", open));
    closeBtns.forEach((b) => b.addEventListener("click", close));
    overlay && overlay.addEventListener("click", close);

    const path = window.location.pathname.replace(/\/$/, "") || "/";
    document.querySelectorAll(".nav-link[href]").forEach((link) => {
      const href = link.getAttribute("href");
      if (!href || href === "#") return;
      const clean = href.replace(/\/$/, "");
      if (path === clean || path.endsWith(clean)) {
        link.classList.add("is-active");
      }
    });
  }

  return { init };
})();
