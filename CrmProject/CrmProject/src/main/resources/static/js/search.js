window.CRM = window.CRM || {};

CRM.search = (function () {
  const INDEX = [
    { group: "CRM", title: "Customer Enquiries", href: "/customerEnquiryPage", keywords: "leads enquiry" },
    { group: "CRM", title: "Follow-ups", href: "/customerFolloupPage", keywords: "followup" },
    { group: "Sales", title: "Products", href: "/productsList", keywords: "courses products" },
    { group: "Sales", title: "Sale Course", href: "/saleCourse", keywords: "sales" },
    { group: "Management", title: "Employees", href: "/emplist", keywords: "staff team" },
    { group: "Management", title: "Add Employee", href: "/addEmployee", keywords: "hire" },
    { group: "Account", title: "Admin Profile", href: "/profileAdmin", keywords: "dashboard admin" },
    { group: "Account", title: "Employee Home", href: "/homeEmployee", keywords: "dashboard employee" },
    { group: "Account", title: "Employee Profile", href: "/profileEmployee", keywords: "profile" },
    { group: "Account", title: "Settings", href: "/settings", keywords: "theme preferences notifications account" }
  ];

  function render(query) {
    const results = document.querySelector("[data-command-results]");
    if (!results) return;
    const q = (query || "").toLowerCase().trim();
    const items = INDEX.filter((item) => {
      const hay = `${item.title} ${item.group} ${item.keywords}`.toLowerCase();
      return !q || hay.includes(q);
    });

    if (!items.length) {
      results.innerHTML = `<div class="empty-state"><h3>No results</h3><p>Try another keyword</p></div>`;
      return;
    }

    results.innerHTML = items
      .map(
        (item) => `
      <a class="command-item" href="${item.href}">
        <div>
          <div class="toast__title">${item.title}</div>
          <div class="toast__msg">${item.group}</div>
        </div>
        <span class="command-item__meta">Open</span>
      </a>`
      )
      .join("");
  }

  function open() {
    const palette = document.querySelector(".command-palette");
    if (!palette) return;
    palette.classList.add("is-open");
    const input = palette.querySelector("[data-command-input]");
    render("");
    input && input.focus();
  }

  function close() {
    document.querySelector(".command-palette")?.classList.remove("is-open");
  }

  function init() {
    document.querySelectorAll("[data-open-search]").forEach((el) => {
      el.addEventListener("click", open);
    });
    document.querySelectorAll("[data-close-search]").forEach((el) => {
      el.addEventListener("click", close);
    });
    const input = document.querySelector("[data-command-input]");
    input && input.addEventListener("input", (e) => render(e.target.value));

    document.addEventListener("keydown", (e) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
        e.preventDefault();
        open();
      }
      if (e.key === "Escape") close();
    });

    document.querySelector(".command-palette")?.addEventListener("click", (e) => {
      if (e.target.classList.contains("command-palette")) close();
    });
  }

  return { init, open, close };
})();
