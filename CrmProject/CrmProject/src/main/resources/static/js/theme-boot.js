(function () {
  const stored = localStorage.getItem("crm-theme") || "light";
  let theme = stored;
  if (stored === "system") {
    theme = window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
  }
  document.documentElement.setAttribute("data-theme", theme);
  document.documentElement.setAttribute("data-theme-pref", stored);

  if (localStorage.getItem("crm-reduce-motion") === "1") {
    document.documentElement.classList.add("reduce-motion");
  }
})();
